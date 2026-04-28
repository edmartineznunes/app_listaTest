import "package:flutter/material.dart";

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int contador = 0;
  TextEditingController textedit = TextEditingController();
  List<Map<String, dynamic>> itens = [];

  void adicionaItem() {
    if (textedit.text.isEmpty) return;
    setState(() {
      itens.add({'produto': textedit.text, 'marcado': false});
      textedit.text = "";
      print(itens);
    });
  }

  void marcaItem(int index) {
    setState(() {
      itens[index]['marcado'] = !itens[index]['marcado'];
    });
  }

  void limpaLista() {
    setState(() {
      itens.clear();
    });
    
  }

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ThemeData(primarySwatch:Colors.indigo ),
      home: Scaffold(
        appBar: AppBar(title: Text("Lista de Supermercado"),
                       backgroundColor: Color.fromARGB(150, 16, 16, 207)),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: textedit,
                      decoration: InputDecoration(
                        labelText: "Digite o Produto:",
                        border: UnderlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: adicionaItem,
                    child: Text('Adicionar'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: itens.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      itens[index]["produto"],
                      style: TextStyle(
                        decoration: itens[index]['marcado']
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),

                    trailing: IconButton(
                      icon: Icon(
                        itens[index]['marcado'] ? Icons.add : Icons.remove,
                      ),
                      onPressed: () => marcaItem(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: limpaLista,
          child: Icon(Icons.refresh),
        ),
      ),
    );
  }
}
