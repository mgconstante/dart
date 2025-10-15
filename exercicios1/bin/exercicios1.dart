void exibe(List<String> tarefas) {
  for (var i = 0; i < tarefas.length; i++) {
    
    print(tarefas[i]);
    
  }
  
}

void listaID(List<int> idsFuncionarios) {
  
  for (var i = 0; i < idsFuncionarios.length; i++) {
    
    if (idsFuncionarios[i] % 2 == 0) {
      print(idsFuncionarios[i]);
    }
    
  }
  
}

int macas(List<String> produtos) {
  int quantidade = 0;
  
  for (var i = 0; i < produtos.length; i++) {
    
    if (produtos[i] == "maçã") {
      quantidade++;
    }
    
  }
  
  return quantidade;
}

void recomenda(List<String> visitados, List<String> carrinho) {
  for (String produto in visitados) {
    
    if (!carrinho.contains(produto)) {
      print("Compre $produto !1");
    }
    
  }
  
}

bool verifica(Set<int> disponiveis, int codigo) {
  return disponiveis.contains(codigo);
}

void promocoes(Set<int> semana, Set<int> mes) {
  Set<int> promocoes = {};

  for (int produto in semana) {
    promocoes.add(produto);
  }
  
  for (int produto in mes) {
    promocoes.add(produto);
  }

  for (int produto in promocoes) {
    print(produto);
  }
  
}

void naoVendidos(Set<String> vendidos, Set<String> estoque){
  Set<String> nVendidos = {};
  for(String produto in estoque){
    
    if(!vendidos.contains(produto)){
      nVendidos.add(produto);
    }
    
  }
  
  print(nVendidos);
}

double total(Map<String, double> preco){
  double total = 0;
  
  for(double valor in preco.values){
    total+= valor;
  }
  return total;
}

void main() {
  /*
  função que receba um mapa de produtos e calcule o valor total dos   produtos.
  */
  
  Map<String, double> precosProdutos = { 

  "Camiseta": 30.0, 

  "Calça": 50.0, 

  "Boné": 15.0, 

  "Tênis": 120.0 

  };
  
  print(total(precosProdutos));
  
  /*
  função que receba esses conjuntos e exiba os produtos em estoque que ainda não foram vendidos.
  */
  
  Set<String> produtosVendidos = {"maçã", "banana", "laranja"};   

  Set<String> produtosEstoque = {"banana", "kiwi", "laranja"};
  
  naoVendidos(produtosVendidos, produtosEstoque);
  
  
  /*
  função que receba os dois sets e exiba todos os IDs que estão   em qualquer uma das promoções.
  */
    
  Set<int> produtosSemana = {1, 2, 3, 4};
  Set<int> produtosMes = {3, 4, 5, 6};
  
  promocoes(produtosSemana, produtosMes);
  

  /*
  função que receba a lista de tarefas e exiba todas as tarefas.
  */

  List<String> tarefas = ["Estudar", "Comprar mantimentos"];
  exibe(tarefas);
  
  

  /*
  função que receba a lista de IDs dos funcionários e exiba       apenas os IDs que são pares.
  */
    
  List<int> idsFuncionarios = [1, 2, 3, 4, 5, 6, 7, 8, 9];
  listaID(idsFuncionarios);
  

  /*
    
   função que, dado uma lista de produtos, conte quantas vezes        o item "maçã" aparece na lista de produtos.
   */
  
  List<String> produtos = 
    ["maçã", "banana", "maçã", "laranja", "maçã"];
  print("A quantidade de maçãs e de ${macas(produtos)}");
 
  /*
  função que receba as listas de produtos visitados e no  carrinho,   exibindo os itens visitados que ainda não estão no  carrinho.
  */
  
  List<String> visitados = 
    ["arroz", "feijão", "macarrão", "leite", "açúcar"]; 

  List<String> carrinho = 
    ["arroz", "feijão", "macarrão", "leite"];
  recomenda(visitados, carrinho);
  

  /*
  função que receba um set de itens disponíveis e um código e         verifique se ele está presente no set.
  */
    
  Set<int> disponiveis = {1, 2, 3, 4, 5};
  int codigo = 3;
  print(verifica(disponiveis, codigo));
  
}
