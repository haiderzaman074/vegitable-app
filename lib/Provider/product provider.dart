import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:vegitable/Models/product_model.dart';

class productprovider with ChangeNotifier{

  List<ProductModel> HerbsProductData =[];
   ProductModel? productModel;

  FatchHerbsProductData()async{

    List<ProductModel> newList =[];

    QuerySnapshot value = await FirebaseFirestore.instance.collection('HerbsProduct').get();
    value.docs.forEach((element){

       productModel = ProductModel(
           productName: element.get('productName'),
           productImage: element.get('ProductImage'),
           productPrice: element.get('productPrice'),
       );
       newList.add(productModel!);
    });
    HerbsProductData = newList;
    notifyListeners();
  }

  List<ProductModel>get getHerbsProductDataList{
    return HerbsProductData;
  }
}