import 'package:e_c_task/const/app_color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../model/product_model.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductModel product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.appBar,
        title: Text(product.category,style: GoogleFonts.poppins(fontSize: 20),)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(
                  product.image,
                  height: 300,
                ),
              ),
              SizedBox(height: 20),
              Text(
                product.title,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text("₹ ${product.price}", style: TextStyle(fontSize: 18)),
              SizedBox(height: 10),
              Text("Category: ${product.category}"),
              SizedBox(height: 10),
              Text("Brand: ${product.brand}"),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber),
                  Text(product.rating.toString())
                ],
              ),
              SizedBox(height: 20),
              Text(product.description),
            ],
          ),
        ),
      ),
    );
  }
}
