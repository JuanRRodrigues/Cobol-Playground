      ******************************************************************
      * PROGRAMA: CLIENTS
      * OBJETIVO: DEMONSTRAR LEITURA DE ARQUIVO, VARIÁVEIS E PROCESSOS
      * AUTOR...: EXEMPLO AJUSTADO
      * VERSÃO..: 1.0
      ******************************************************************

       IDENTIFICATION DIVISION.
       PROGRAM-ID. CLIENTS.

      ******************************************************************
      * DEFINIÇÃO DO AMBIENTE
      ******************************************************************
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.   *> Usa vírgula como separador decimal

       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARQ-CLIENTES ASSIGN TO 'INARQCLI.TXT'
                FILE STATUS IS FS-INARCLI.  *> Status do arquivo
           SELECT SARQCLI ASSIGN TO 'SARQCLI.TXT'
                FILE STATUS IS FS-SARQCLI.  *> Status do arquivo

      ******************************************************************
      * DECLARAÇÃO DE DADOS
      ******************************************************************
       DATA DIVISION.
       FILE SECTION.

       FD ARQ-CLIENTES
              RECORDING MODE IS F.   *> Arquivo de registros fixos
           COPY "BOOKCLI".

       FD SARQCLI
           RECORDING MODE IS F.
       01 REG-SARQCLI.
       05 SARQ-AGENCIA     PIC X(04).
       05 SARQ-CONTA       PIC X(05).
       05 SARQ-NOME        PIC X(30).
       05 SARQ-GERENTE     PIC X(03).
       05 SARQ-TIPO-CONTA  PIC 9(01).
       05 SARQ-SALDO       PIC 9(10)V99.
           RECORDING MODE IS F.

       
       

       WORKING-STORAGE SECTION.
       01 FS-INARCLI             PIC 9(02).          *> Status do arquivo
       01 FS-SARQCLI             PIC 9(02).          *> Status do arquivo
       01 WRK-CONTADOR           PIC 9(03) COMP.     *> Contador de registros
       01 REG-SALDO-ED           PIC Z(10).99.       *> Saldo formatado

      ******************************************************************
      * INÍCIO DO PROCESSAMENTO
      ******************************************************************
       PROCEDURE DIVISION.

      *-------------------------- PROGRAMA PRINCIPAL
       0100-PRINCIPAL SECTION.
           PERFORM 0200-INICIAR  
           PERFORM 0300-PROCESSAR 
           PERFORM 0400-FINALIZAR
           STOP RUN.
       0100-FIM. EXIT.

      *-------------------------- ROTINA DE INICIALIZAÇÃO
       0200-INICIAR SECTION.

           OPEN INPUT ARQ-CLIENTES.
           OPEN OUTPUT SARQCLI.

           IF ARQ-CLIENTES NOT EQUAL ZEROS OR
              SARQCLI NOT EQUAL EQUAL ZEROS
              DISPLAY "ARQUIVOS(S) NAO ABERTOS(S)"
              GOBACK
           END-IF
 

      *    Exemplos comentados para entrada manual:
      *    DISPLAY "DIGITE SEU NOME: "
      *    ACCEPT REG-NOME
      *
      *    DISPLAY "CONTA 1-Santander 2-Itau 3-Bradesco"
      *    ACCEPT REG-TIPO-CONTA
      *
      *    DISPLAY "DIGITE SEU SALDO: "
      *    ACCEPT REG-SALDO

           DISPLAY "============================".
       0200-FIM. EXIT.

      *-------------------------- ROTINA DE PROCESSAMENTO
       0300-PROCESSAR SECTION.

      *    EVALUATE REG-TIPO-CONTA
      *        WHEN 1
      *             DISPLAY "CONTA SANTANDER"
      *         WHEN 2
      *             DISPLAY "CONTA ITAU"
      *         WHEN 3
      *             DISPLAY "CONTA BRADESCO"
      *         WHEN OTHER
      *             DISPLAY "CONTA INVALIDA" 
      *    END-EVALUATE

           
       

            ADD 1 TO WRK-CONTADOR
            IF REG-SALDO >= 5000 AND 
              (REG-TIPO-CONTA = 1 OR REG-TIPO-CONTA = 2)

              STRING REG-AGENCIA        DELIMITED BY SIZE
                     REG-CONTA          DELIMITED BY SIZE
                     REG-TIPO-CONTA     DELIMITED BY SIZE
                     REG-SALDO          DELIMITED BY SIZE
              INTO   REG-SARQCLI.       

              WRITE REG-SARQCLI.   
             
              

            
            
             IF FS-SARQCLI NOT EQUAL ZEROS
               DISPLAY "ERRO A GRAVAR " REG-AGENCIA REG-CONTA
              END-IF

               ADD 1 TO WRK-CONTADOR-VALIDO
           ELSE









                    ADD 1 TO WRK-CONTADOR-INVALIDO

           END-IF.

      *   Exemplos de operações matemáticas (comentados):
      *   ADD 500 TO REG-SALDO
      *   SUBTRACT 200 FROM REG-SALDO
      *   MULTIPLY REG-SALDO BY 2 GIVING REG-SALDO
      *   DIVIDE REG-SALDO BY 3 GIVING REG-SALDO
      *   COMPUTE REG-SALDO = REG-SALDO * 1,10

       0300-FIM. EXIT.

      *-------------------------- ROTINA DE FINALIZAÇÃO
       0400-FINALIZAR SECTION.
           DISPLAY "---------------------------"
           DISPLAY "AGENCIA: " REG-AGENCIA
           DISPLAY "CONTA..: " REG-CONTA
           DISPLAY "NOME...: " REG-NOME
           DISPLAY "GERENTE: " REG-GERENTE
           DISPLAY "TIPO...: " REG-TIPO-CONTA
           DISPLAY "SALDO..: " REG-SALDO
           DISPLAY "--- FIM DO PROGRAMA ---".
       0400-FIM. EXIT.
