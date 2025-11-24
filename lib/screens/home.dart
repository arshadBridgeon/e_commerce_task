import 'package:e_c_task/const/app_color.dart';
import 'package:e_c_task/screens/login.dart';
import 'package:e_c_task/screens/product_detailpage.dart';
import 'package:e_c_task/service/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../model/product_model.dart';
import '../service/api_service.dart';

class HomePge extends StatefulWidget {
  const HomePge({super.key});

  @override
  State<HomePge> createState() => _HomePgeState();
}

class _HomePgeState extends State<HomePge> {
    final FirebaseService firebaseService = FirebaseService();

  List<ProductModel> products = [];
  List<ProductModel> filteredProducts = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    final data = await ProductService().fetchProducts();
    setState(() {
      products = data;
      filteredProducts = data;
    });
  }
  
  void openDialog(){
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text('Log Out'),
      actions: [

         TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancel')),
        ElevatedButton(onPressed: (){
          Navigator.pop(context);
          firebaseService.logout();
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage(),));
        }, child: Text('Conform')),
       
      ],
    ),);
  }
  
  void search(String query) {
    final suggestion = products.where((item) {
      final titleLower = item.title.toLowerCase();
      final searchLower = query.toLowerCase();
      return titleLower.contains(searchLower);
    }).toList();

    setState(() {
      filteredProducts = suggestion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.appBar,
        title: Text(
          'Products',
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            openDialog();
          }, icon: Icon(Icons.logout))
        ],
      ),
      body: products.isEmpty
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: searchController,
                    onChanged: search,
                    decoration: InputDecoration(
                      hintText: "Search products...",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),

          
            Expanded(
                  child: ListView.builder(
                    
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final p = filteredProducts[index];

                      return Card(
                        margin: EdgeInsets.symmetric(horizontal: 19, vertical: 17),
                        elevation: 4,
                        child: ListTile(
                         leading: Image(image: NetworkImage(p.image)),
                          title: Text(p.title),
                          subtitle: Text("₹ ${p.price}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, color: Colors.amber),
                              Text(p.rating.toString())
                            ],
                          ),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailPage(product: p),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
