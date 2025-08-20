#include <SPI.h>
#include <LoRa.h>
#include <Ticker.h>
#include <SoftwareSerial.h>
#include "biblioteca.h"

#define RFM95_NSS PA4
#define RFM95_RES PB0  //--PA8   --PB0
#define RFM95_DIO0 PB9 //--PB9  --PA12
#define ped PB12
#define botDelay 400            //delay para debounce
#define LED_tx PB1              
#define LED_sinal PA11          //LED de sinalização
#define ACK_Delay 1000          //tempo de espera para receber o ACK antes do próximo envio

volatile bool ped_trigger = 0;
long ultTempo = 0;             //tempo da última interrupção
long ultMSG = 0;

byte enderLocal = 0x03;     //REMOVER DEPOIS E FAZER TESTE
byte enderDestino = 0x04;   //REMOVER DEPOIS E FAZER TESTE
byte msgID = 1;

byte ACK = 1;
byte INI = 999999;
bool flag_ACK = 0;
long lastSyncTime = 0;

volatile bool receberPac = false; //flag definido pelo callback para executar o processo no loop
volatile bool receberACK = false;
volatile int tamPac;

void onTimer_sinal();
void onTimer_tx();

Ticker DeslLED_sinal(onTimer_sinal, 10000, 1);
Ticker DeslLED_tx(onTimer_tx, 100, 1);

void iniciLED() {
  pinMode(LED_tx, OUTPUT);
  digitalWrite(LED_tx, LOW);  //HIGH -- current sinking
  pinMode(LED_sinal, OUTPUT);
  digitalWrite(LED_sinal, LOW); //HIGH -- current sinking
}

void iniciBot() {
  pinMode(ped, INPUT_PULLUP);
  attachInterrupt(ped, ISR, FALLING);
}

void syncRadio() {
  //faz um burst de 4 envios para conectar ao rádio oposto quando for inicializado
  //a cada 10 minutos, fazer a sincronização
  for (byte i = 0; i < 4; i++){
    enviaINI();
  }
  lastSyncTime = millis();
}

void ISR() {
  if (!digitalRead(ped)) {  //negado por causa do pull-up
    ped_trigger = 1;
  }
  else {
    ped_trigger = 0;
  }
}

void onTimer_sinal() {
  digitalWrite(LED_sinal, LOW);
}

void onTimer_tx() {
  digitalWrite(LED_tx, LOW);
}

void onReceive(int packetSize) {
  tamPac = packetSize;
  packetSize = LoRa.parsePacket();
  receberPac = true;
  receberACK = true;
  Serial.println("tamPac: " + String(tamPac));
}

void recebPac() {
  //packetSize = LoRa.parsePacket();   //checa se o pacote foi recebido e retorna o tamanho em bytes
  if (tamPac == 0) return;   //FAZER ALGO AQUI PARA AVISAR QUE A MENSAGEM NÃO CHEGOU OU TEVE ALGUM PROBLEMA

  byte recipiente = LoRa.read();           //endereço do recipiente (este módulo)
  byte remetente = LoRa.read();           //endereço do remetente (módulo de origem da mensagem)
  byte msgEntradaID = LoRa.read();        //número (ID) da mensagem
  byte msgEntradaCompri = LoRa.read();    //comprimento em bytes da mensagem
  String msgEntrada = "";                 //mensagem propriamente dita
  //Serial.println(msgEntradaCompri);
  while (LoRa.available()) {
    msgEntrada += (char)LoRa.read();      //adiciona os bytes (characteres) um a um
  }

  Serial.println("Mensagem: " + msgEntrada);
  Serial.println("Remetente: 0x" + String(remetente, HEX));
  Serial.println("Destinatario: 0x" + String(recipiente, HEX));
  Serial.println("ID da mensagem: " + String(msgEntradaID));
  Serial.println("Comprim. da mensagem: " + String(msgEntradaCompri));
  Serial.println("RSSi medio: " + String(LoRa.packetRssi()));
  Serial.println("SNR: " + String(LoRa.packetSnr()));
  //Serial.println("ACK: " + String(ACK));
  Serial.println();

  digitalWrite(LED_tx, HIGH);
  digitalWrite(LED_sinal, HIGH);
  DeslLED_tx.start();
  DeslLED_sinal.start();

  enviaACK();
}

void enviaMsg(String msgSaida) {
  LoRa.beginPacket();                //inicia o pacote
  LoRa.write(enderDestino);          //adiciona o endereço de destino no pacote
  LoRa.write(enderLocal);            //adiciona o endereço local no pacote
  LoRa.write(msgID);                 //adiciona o número (ID) da mensagem no pacote
  LoRa.write(msgSaida.length());     //adiciona o valor de comprimento em bytes da mensagem no pacote
  LoRa.print(msgSaida);
  LoRa.endPacket();                  //finaliza o pacote
  msgID++;                           //incrementa o número (ID) da mensagem no pacote
  ultMSG = millis();
  
  digitalWrite(LED_tx, HIGH);
  digitalWrite(LED_sinal, HIGH);
  DeslLED_tx.start();
  DeslLED_sinal.start();
}

void enviaINI() {
  delay(100);
  LoRa.beginPacket();
  LoRa.write(INI);
  LoRa.endPacket();
  Serial.println("Enviou sinal de pareamento!");
  Serial.println();
  LoRa.receive();
}

void enviaACK() {
  delay(500);
  LoRa.beginPacket();
  LoRa.write(ACK);
  LoRa.endPacket();
  Serial.println("Enviou ACK!");
  Serial.println();
  ACK++;
  LoRa.receive();
}

void recebACK() {
  byte ack = LoRa.read();
  Serial.println("ACK: " + String(ack));
}

void checkACK() {
  if (millis() - ultMSG > ACK_Delay) {
    Serial.println("Tenta acionar lampada no poste oposto novamente!");
    Serial.println();
  }
  flag_ACK = 0;
}
/*
// ------------------------------------------------------------------------------
// MÁQUINA DE ESTADOS PRINCIPAL
// ------------------------------------------------------------------------------
enum estadosistema {
  ETAPA0, // Etapa inicial associada à inicialização do sistema
  ETAPA1, // Etapa associada ao envio de um comando
  ETAPA2, // Etapa associada à eliminação de eventuais ecos
  ETAPA3, // Etapa associada à receção da resposta
  ETAPA4, // Etapa associada ao processamento da resposta
  ETAPA5, // Etapa associada à formatação do payload json
  ETAPA6, // Etapa associada ao envio do payload via LoRa
  ETAPA7, // Etapa associada ao delay para cumprir período de amostragem
  ETAPAX  // Etapa associada à gestão de erros
}
estado = ETAPA0;

// ------------------------------------------------------------------------------
// SÍMBOLOS
// ------------------------------------------------------------------------------
#define NbrMaxTentativas 5
#define SampleTime 12000 // Período de amostragem em milissegundos.
// ------------------------------------------------------------------------------
// CONSTANTES
// ------------------------------------------------------------------------------
const byte rxPin = PB3;
const byte txPin = PB4;

// ------------------------------------------------------------------------------
// REGISTOS
// ------------------------------------------------------------------------------
//*******************************************************************************
// Timetag (read)
//*******************************************************************************
byte ReadBatteryVoltage[] = {
  0x01,
  0x04,
  0x33, // ADD_INI_H
  0x1A, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x01  // ADD_NBR_L
}; // Solicita o valor da tensão da bateria
// ---------------------------------------------------------------------Função D
// REAL-TIME CLOCK
//*******************************************************************************
// Timetag (read)
//*******************************************************************************
byte ReadTimetagAll[] = {
  0x01,
  0x03,
  0x90, // ADD_INI_H
  0x13, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x03  // ADD_NBR_L
};
// Respondeu com: 0x01 0x03 0x06 0x0B 0x03 0x02 0x0D 0x0D 0x01 0x03 0x01 0x02 0x05
//                               -----------------------------
//                               12 3 2 13 13 1
//
//*******************************************************************************
// Timetag: mês e ano (read) [Funcionou]
//*******************************************************************************
byte ReadTimetagMesAno[] = {
  0x01,
  0x03,
  0x90, // ADD_INI_H
  0x15, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x01  // ADD_NBR_L
};
// Respondeu com: 0x01 0x03 0x02 0x0D 0x01 0x07 0x0D 0x01 0x04
//                               ---------
//                                Y    M
//                               13   Jan
// Depois de alterar com (*1)
// Respondeu com: 0x01 0x03 0x02 0x17 0x02 0x03 0x06 0x07 0x05
//                               ---------
//                                Y    M
//                               23   Fev
//*******************************************************************************
// Timetag: data e hora (write)
//*******************************************************************************
byte WriteTimetag[] = {
  0x01,
  0x10,
  0x90, // ADD_INI_H
  0x13, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x03, // ADD_NBR_L
  0x06, // Envia 6 bytes
  0x00, // Minutos 0
  0x00, // Segundos 0
  0x0F, // Dia 15
  0x0C, // Hora 12
  0x17, // Ano ( 20) 23
  0x02  // Mes (Fev) 02
};
// Respondeu com: 0x01 0x10 0x90 0x13 0x00 0x03 0x05 0x0C 0x0C 0x0D
// ---------------------------------------------------------------------Função C
//
//*******************************************************************************
// Load control mode (read) {Funcionou]
//*******************************************************************************
byte ReadControlMode[] = {
  0x01,
  0x03,
  0x90, // ADD_INI_H
  0x3D, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x01  // ADD_NBR_L
};
// Respondeu com 0x01 0x03 0x02 0x00 0x04 0x0B 0x09 0x08 0x07
//                         2Byt           -------------------
//                              ----------        CRC
//                                0004H Light ON+ Timer1
//
//*******************************************************************************
// Load control mode (write) [APARENTEMENTE FUNCIONA MAS NÃO RESPONDE]
//*******************************************************************************
byte WriteControlMode[] = {
  0x01,
  0x10,
  0x90, // ADD_INI_H
  0x3D, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x01, // ADD_NBR_L
  0x02,
  0x00,
  0x00
};
//*******************************************************************************
// Manual control mode
//*******************************************************************************
byte ManualLoadControl[] = {
  0x01,
  0x05,
  0x00, // ADD_INI_H
  0x02, // ADD_INI_L
  0xFF, // ADD_NBR_H
  0x00  // ADD_NBR_L
}; // Manual load control
//*******************************************************************************
// Default load control mode (read)
//*******************************************************************************
byte ReadDefaultLoadMode[] = {
  0x01,
  0x03,
  0x90, // ADD_INI_H
  0x6A, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x01  // ADD_NBR_L
}; // Default load On/Off in manual mode (read)
// Resposta:
// 0x01 0x03 0x02 0x00 0x01
//
//*******************************************************************************
// Default load control mode (write)
//*******************************************************************************
byte WriteDefaultLoadMode[] = {
  0x01,
  0x10,
  0x90, // ADD_INI_H
  0x3D, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x01, // ADD_NBR_L
  0x02,
  0x00,
  0x04
}; // Default load On/Off in manual mode (write)

//*******************************************************************************
// Repõe especificações de fábrica
//*******************************************************************************
byte RestoreDevice[] = {
  0x01,
  0x05,
  0x00, // ADD_INI_H
  0x13, // ADD_INI_L
  0xFF, // ADD_NBR_H
  0x00  // ADD_NBR_L
}; // Restore defaults
//*******************************************************************************
// Manda desligar carga (modo manual)
//*******************************************************************************
byte LoadOff[] = {
  0x01, // id do dispositivo
  0x05, // código da função
  0x00, // ADD_INI_H
  0x02, // ADD_INI_L
  0x00, // ADD_NBR_H
  0x00, // ADD_NBR_L
}; // manda desligar carga (modo manual)
//*******************************************************************************
// Manda ligar carga (modo manual)
//*******************************************************************************
byte LoadOn[] = {
  0x01, // id do dispositivo
  0x05, // código da função
  0x00, // ADD_INI_H
  0x02, // ADD_INI_L
  0xFF, // ADD_NBR_H
  0x00, // ADD_NBR_L
}; // manda ligar carga (modo manual)


byte FrameToSend[20] = {};
byte recvData[20];

byte nbrRecBytes = 0;  // Numero de bytes recebidos (depois do eco)
byte nbrSentBytes = 0; // Numero de bytes enviados

byte NbrTentativas = 0; // Conta o número de tentativas inválidas associado a um determinado comando.

unsigned long timCleanSerial;
unsigned long sampleTimeCounter;
// ------------------------------------------------------------------------------
// OBJETOS
// ------------------------------------------------------------------------------
SoftwareSerial mySerial(rxPin, txPin);
*/
void setup() {
  Serial.begin(115200);
  Serial.println("Conectando via LoRa");
  delay(500);
  iniciBot();
  iniciLED();

  LoRa.setPins(RFM95_NSS, RFM95_RES, RFM95_DIO0);
  if (!LoRa.begin(868E6)) {
    Serial.println("LoRa falhou ao iniciar");
    while (1);
  }
  LoRa.setTxPower(14);
  LoRa.setSyncWord(0x9A);
  LoRa.enableCrc();
  //
  LoRa.onReceive(onReceive);  //COMENTAR
  //LoRa.receive();  //COMENTAR
  Serial.println("LoRa foi inicializada com sucesso");
  Serial.println();

  syncRadio();
  /*
  FrameToSend[19] = 0; // No último byte coloca-se o numero de bytes a transmitir. Inicialmente é zero.
  Serial.setTimeout(50); // Timeout de 10 ms. Experimentalmente verifiquei que o intervalo de tempo
  // entre o fim do envio de uma frame e a receção da resposta anda entre 20 e 30 ms.
  // 50ms é para garantir que a frame de resposta se consegue captar.
  mySerial.begin(115200); // Instancia porta série (software)*/
}

void loop() {
  if (receberPac)
  {
    if (tamPac == 17) {
      recebPac();
      receberPac = false;
      //light_time_on = millis();
      LoRa.receive();
    }
  }

  if (receberACK) {
    if (tamPac == 1) {
      recebACK();
      Serial.println("Recebi o ACK");
      Serial.println();
      receberACK = false;
      LoRa.receive();
    }
  }
     
  if (millis() - lastSyncTime > (600000 + random(60000))) {
    syncRadio();
  }
  
  DeslLED_sinal.update();
  DeslLED_tx.update();

  if (ped_trigger) {
    if (millis() - ultTempo > botDelay) {    //debounce

      String mensagem = "Sensor data!!";
      enviaMsg(mensagem);
      Serial.println("Enviando " + mensagem);
      Serial.println();

      digitalWrite(LED_tx,HIGH);
      delay(100);
      digitalWrite(LED_tx,LOW);

      /*nbrSentBytes =  sizeof(LoadOn) / sizeof(LoadOn[0]);

      createModbusFrame(FrameToSend, LoadOn, nbrSentBytes); // Gera frame
      Serial.write(FrameToSend, FrameToSend[19]); // Envia frame
      Serial.flush(); // Aguarda que todos os bytes sejam enviados...*/

      ultTempo = millis();
      LoRa.receive();
    }
    ped_trigger = 0;
  }
/*
    switch (estado) {
    case ETAPA0: // Etapa inicial onde se podem incluir eventuais operações de housekeeping
      while (Serial.available()) Serial.read(); // Limpa buffer do porto série
      estado = ETAPA1;
      break;

    case ETAPA1: // Envia comando para o TRACER
      nbrSentBytes =  sizeof(ReadBatteryVoltage) / sizeof(ReadBatteryVoltage[0]);

      createModbusFrame(FrameToSend, ReadBatteryVoltage, nbrSentBytes); // Gera frame
      Serial.write(FrameToSend, FrameToSend[19]); // Envia frame
      Serial.flush(); // Aguarda que todos os bytes sejam enviados...
      estado = ETAPA2;
      break;

    case ETAPA2: // Elimna ecos do envio do comando
      timCleanSerial = millis();
      while ((millis() - timCleanSerial) < 1) Serial.read(); // Lê o que houver no porto série durante 1 ms (independentemente do que lá existir).
      // Admitindo que o Serial.read requer 5us para ser executado (80 ciclos de clock), em
      // 1 ms é capaz de ler 200 Bytes.
      estado = ETAPA3;
      break;

    case ETAPA3: // Aguarda pela receção da resposta
      nbrRecBytes = Serial.readBytes(recvData, 20); // Aguarda 50 ms por 20 bytes de dados
      mySerial.println( nbrRecBytes);
      // Tempo terminou... x tem o número de bytes lidos
      if (!nbrRecBytes) { // O numero de bytes é zero... ou o Tracer não respondeu ou respondeu e
        NbrTentativas++;  // a frame não pode ser lida... aguarda um tempo e volta a tentar
        delay(100);       // caso ainda não tenham sido excedidas as tentativas para esta frame.
        if (NbrTentativas < NbrMaxTentativas) {
          estado = ETAPA1; // Volta a enviar o mesmo comando
        } else {
          estado = ETAPAX; // Vai para etapa de gestão de erro...
        }
      } else {
        estado = ETAPA4; // Recebeu uma resposta e agora é preciso processá-la
      }
      break;

    case ETAPA4: // Processa resposta
      // Neste momento, a variável x tem o número de bytes que foram lidos
      // Primeiro, confirmar se o CRC está correto
      if (CRC16_2(recvData, nbrRecBytes)) { // CRC incorreto... pede para repetir
        NbrTentativas++;
        delay(100);
        if (NbrTentativas < NbrMaxTentativas) {
          estado = ETAPA1; // Volta a enviar o mesmo comando
        } else {
          estado = ETAPAX; // Vai para etapa de gestão de erro...
        }
      } else {
        estado = ETAPA5; // CRC correto... organiza os dados para o envio
      }
      break;

    case ETAPA5: // Organiza Payload
      NbrTentativas = 0;
      estado = ETAPA6;
      break;

    case ETAPA6: // Transmite Payload
      sampleTimeCounter = millis();
      for (int i = 0; i < nbrRecBytes; i++) mySerial.print(recvData[i], HEX);
      mySerial.println("");
      mySerial.flush();
      estado = ETAPA7;
      break;

    case ETAPA7: // Aguarda para cumprir período de amostragem
      if ((millis() - sampleTimeCounter) > SampleTime) estado = ETAPA0; // Delay de 2 minutos
      break;

    case ETAPAX: // Erro
      NbrTentativas = 0;
      mySerial.println("Erro");
      sampleTimeCounter = millis();
      estado = ETAPA7;
      break;

    default: // agarra-me se cair ;)
      estado = ETAPA0;
      break;
  }*/
}
