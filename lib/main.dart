import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: ProductPage(),
  ),
  );
}

class Product {
  String name;
  int price;
  String imageUrl; 

 
  Product({required this.name, required this.price, required this.imageUrl});
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  List<Product> products = [
    
    Product(name: "NASI", price: 5000, imageUrl: ""),
    Product(name: "Ayam", price: 8000, imageUrl: ""),
    Product(name: "Tahu", price: 6000, imageUrl: ""),
  ];

  void addProduct(Product product){
    setState(() {
      products.add(product);
    });
  }

  void updateProduct(int index, Product product){
    setState(() {
      products[index] = product;
    });
  }

  void deleteProduct(int index) {
    setState(() {
      products.removeAt(index);
    });
  }

  void showForm({Product? product, int? index}) {
    TextEditingController nameController = TextEditingController(text: product?.name ?? "",);
    TextEditingController priceController = TextEditingController(text: product?.price.toString() ?? "",);
    TextEditingController imageUrlController = TextEditingController(text: product?.imageUrl ?? "",);

    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text(product == null ? "Tambah Product" : "Update Product"),
        content: Column(
          mainAxisSize: MainAxisSize.min, 
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Nama Product"
              ),
            ),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number, 
              decoration: InputDecoration(
                labelText: "Price Product"
              ),
            ),
            
            TextField(
              controller: imageUrlController,
              decoration: InputDecoration(
                labelText: "Image URL"
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            child: Text("Simpan"),
            onPressed: () {
              final newproduct = Product(
                name: nameController.text, 
                price:int.parse(priceController.text),
                imageUrl: imageUrlController.text, 
              );

              if(product == null) {
                addProduct(newproduct);
              } else {
                updateProduct(index!, newproduct);
              }
              Navigator.pop(context);
              
            },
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
        title: Text("Produk"),
        backgroundColor: const Color.fromARGB(255, 114, 225, 2),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index){
          return ListTile(
            
            leading: products[index].imageUrl.isNotEmpty 
                ? Image.network(
                    products[index].imageUrl, 
                    width: 50, 
                    height: 50, 
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image, size: 50),
                  )
                : Icon(Icons.image, size: 50),
            title: Text(products[index].name),
            subtitle: Text("Rp ${products[index].price}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min, 
              children: [
                IconButton(
                  onPressed: () =>
                showForm(product: products[index], index: index), 
                icon: Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () =>deleteProduct(index),
                icon: Icon(Icons.delete),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(), 
        child: Icon(Icons.add),),
    );
  }
}