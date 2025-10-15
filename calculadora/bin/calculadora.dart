import 'dart:io';

void main() {
  
  double n1= 0;
  double n2 = 0;
  String oper = "";
  String? entrada = "";
  List<String> operacoes = <String>["+", "-", "*", "/"];
 
  
  void soma(){
    print(n1+n2);
  }

  void sub(){
    print(n1-n2);
  }

  void mult(){
    print(n1*n2);
  }

  void div(){
    print(n1/n2);
  }
  void calcula(){
      switch(oper){
    case "+":
      soma();
      break;

    case "-":
      sub();
      break;

    case "*":
      mult();
      break;
    
    case "/":
      div();
      break;
}
  }
  void getOper(){
    print("Qual a operacao? ${operacoes.toString()}");
    entrada = stdin.readLineSync();
    
    if(entrada!=null){
      if(operacoes.contains(entrada)){
        oper = entrada!;
      }else{
        print("Operacao invalida");
        getOper();
      }
    }
  }

  print("Digite os valores");
  entrada = stdin.readLineSync();

  if(entrada!=null){
    if(entrada!=""){
      n1 = double.parse(entrada!);
    }
  }
  entrada = stdin.readLineSync();
    if(entrada!=null){
    if(entrada!=""){
      n2 = double.parse(entrada!);
    }
    getOper();
    calcula();
  }


  
  
    




  
}
