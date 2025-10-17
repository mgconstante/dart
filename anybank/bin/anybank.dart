import "package:anybank/conta.dart";

void main(){
  Conta contaMatheus = ContaCorrente("Matheus", 1000);
  Conta contaRoberta = ContaPoupanca("Roberta", 1000);
  
  List<Conta> contas = [contaMatheus, contaRoberta];

  for(Conta conta in contas){
    conta.imprimeSaldo();
  }

  contaMatheus.receber(500);
  contaRoberta.receber(4000);
  contaMatheus.enviar(1800);



}