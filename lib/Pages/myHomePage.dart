import 'package:first_app/models/plats.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int quantite1 = 0;
  int quantite2 = 0;
  int quantite3 = 0;
  int quantite4 = 0;
  int quantite5 = 0;
  int quantite6 = 0;
  List<Plats> plats = [
    Plats(
      nom: "Mafé",
      description: "Un bon plat",
      prix: 2500,
      quantite: 0,
      imageUrl: "images/mafe.webp",
    ),
    Plats(
      nom: "Yassa viande",
      description: "Un plat de yassa",
      prix: 4500,
      quantite: 0,
      imageUrl: "images/yassa_viande.jpg",
    ),
    Plats(
      nom: "Poisson braise",
      description: "Un bon plat de poisoon",
      prix: 8000,
      quantite: 0,
      imageUrl: "images/poisson_braise.jpg",
    ),
  ];

  int get totalArticles {
    int total = 0;
    for (var plat in plats) {
      total += plat.quantite;
    }
    return total;
  }

  void _afficherPanier() {
    final platsChoisis = plats.where((plat) => plat.quantite > 0).toList();
    double prixTotal = 0;
    for (var plat in platsChoisis) {
      prixTotal += plat.prix * plat.quantite;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Mon Panier"),
          content: platsChoisis.isEmpty
              ? const Text("Votre panier est vide.")
              : SizedBox(
                  width: 350,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ...platsChoisis.map((plat) {
                          final sousTotal = plat.prix * plat.quantite;
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    "${plat.nom} x${plat.quantite}",
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                                Text(
                                  "${sousTotal.toStringAsFixed(0)} FCFA",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Total à payer :",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "${prixTotal.toStringAsFixed(0)} FCFA",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Fermer"),
            ),
            if (platsChoisis.isNotEmpty)
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  setState(() {
                    for (var plat in plats) {
                      plat.quantite = 0;
                    }
                  });
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Commande effectuée ! Total : ${prixTotal.toStringAsFixed(0)} FCFA",
                      ),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 3),
                    ),
                  );
                },
                child: const Text("Commander"),
              ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: _afficherPanier,
              icon: Badge(
                label: Text("$totalArticles"),
                child: const Icon(Icons.shopping_cart),
              ),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: plats.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
               child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(child: Image.asset(plats[index].imageUrl)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          plats[index].nom,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          plats[index].description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("${plats[index].prix}"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (plats[index].quantite > 0) {
                            setState(() {
                              plats[index].quantite--;
                            });
                          }
                        },
                      ),
                      Text(
                        "${plats[index].quantite}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            plats[index].quantite++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      /* ListView(
        children: [
          // Plat 1 : Pizza
          Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(child: Image.asset("images/pizza.jpg")),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Pizza",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Une bonne pizza savoureuse et fondante",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("2000 FCFA"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (quantite1 > 0) {
                            setState(() {
                              quantite1--;
                            });
                          }
                        },
                      ),
                      Text(
                        "$quantite1",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            quantite1++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Plat 2 : Mafé
          Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(child: Image.asset("images/mafe.webp")),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Mafé",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Un bon plat de mafé à la pâte d'arachide",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("2500 FCFA"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (quantite2 > 0) {
                            setState(() {
                              quantite2--;
                            });
                          }
                        },
                      ),
                      Text(
                        "$quantite2",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            quantite2++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Plat 3 : Yassa Viande
          Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(child: Image.asset("images/yassa_viande.jpg")),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Yassa Viande",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Un bon riz avec sauce d'oignons et viande",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("2500 FCFA"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (quantite3 > 0) {
                            setState(() {
                              quantite3--;
                            });
                          }
                        },
                      ),
                      Text(
                        "$quantite3",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            quantite3++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Plat 4 : Yassa Poulet
          Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(child: Image.asset("images/yassa_poulet.jpg")),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Yassa Poulet",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Un bon poulet mariné au citron et oignons",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("3000 FCFA"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (quantite4 > 0) {
                            setState(() {
                              quantite4--;
                            });
                          }
                        },
                      ),
                      Text(
                        "$quantite4",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            quantite4++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Plat 5 : Poisson Braisé
          Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(child: Image.asset("images/poisson_braise.jpg")),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Poisson Braisé",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Poisson bien assaisonné et braisé au feu",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("4000 FCFA"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (quantite5 > 0) {
                            setState(() {
                              quantite5--;
                            });
                          }
                        },
                      ),
                      Text(
                        "$quantite5",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            quantite5++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Plat 6 : Tchiep Poulet
          Card(
            elevation: 10,
            child: Container(
              height: 95,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(child: Image.asset("images/tchiep_poulet.jpg")),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Tchiep Poulet",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Un bon plat de tchiep doux et onctueux",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("3000 FCFA"),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          if (quantite6 > 0) {
                            setState(() {
                              quantite6--;
                            });
                          }
                        },
                      ),
                      Text(
                        "$quantite6",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            quantite6++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ), */
    );
  }
}
