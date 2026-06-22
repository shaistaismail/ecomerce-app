// ignore_for_file: file_names, prefer_const_constructors

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:image_card/image_card.dart';

import '../Models/product-model.dart';
import '../Screens/user_panel/product-details-screen.dart';
import '../Utils/appconstant.dart';



class FlashSaleWidget extends StatelessWidget {
  const FlashSaleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<QuerySnapshot>(
      future: FirebaseFirestore.instance
          .collection('products')
          .where('isSale', isEqualTo: true)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text("Error"));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(
            height: Get.height / 5,
            child: Center(child: CupertinoActivityIndicator()),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text("No products found!"));
        }

        final docs = snapshot.data!.docs;

        return SizedBox(
          height: Get.height / 5,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index];

              // ✅ SAFE IMAGE + SAFE LIST FIX
              final List<String> images =
              data['productImages'] != null
                  ? List<String>.from(data['productImages'])
                  : [];

              ProductModel productModel = ProductModel(
                productId: data['productId'],
                categoryId: data['categoryId'],
                productName: data['productName'],
                categoryName: data['categoryName'],
                salePrice: data['salePrice'],
                fullPrice: data['fullPrice'],
                productImages: images, // ✅ FIXED
                deliveryTime: data['deliveryTime'],
                isSale: data['isSale'],
                productDescription: data['productDescription'],
                createdAt: data['createdAt'],
                updatedAt: data['updatedAt'],
              );

              return GestureDetector(
                onTap: () {
                  Get.to(() => ProductDetailsScreen(
                    productModel: productModel,
                  ));
                },
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: FillImageCard(
                    borderRadius: 20.0,
                    width: Get.width / 3.5,
                    heightImage: Get.height / 12,

                    // ✅ SAFE IMAGE FIX (MAIN ISSUE SOLVED)
                    imageProvider: CachedNetworkImageProvider(
                      images.isNotEmpty
                          ? images[0]
                          : "https://via.placeholder.com/150",
                    ),

                    title: Text(
                      productModel.productName,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10),
                    ),

                    footer: Row(
                      children: [
                        Text(
                          "Rs ${productModel.salePrice}",
                          style: TextStyle(fontSize: 10),
                        ),
                        SizedBox(width: 3),
                        Text(
                          "${productModel.fullPrice}",
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.red,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}