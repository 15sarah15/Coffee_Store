import 'package:coffee_store/Core/Const/App_Color.dart';
import 'package:coffee_store/Core/Const/app_text_style.dart';
import 'package:coffee_store/Feature/HomePages/product_data/data_model.dart';
import 'package:coffee_store/Feature/Order/Views/OrderScreen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DetailProduct extends StatefulWidget {
  const DetailProduct({super.key, required this.product});
  final Product product;

  @override
  State<DetailProduct> createState() => _DetailProductState();
}

class _DetailProductState extends State<DetailProduct> {
  final List colorsList = [
    {'name': 'S'},
    {'name': 'M'},
    {'name': 'L'},
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Detail"),
        actions: [
          IconButton(icon: Icon(Icons.favorite_border), onPressed: () {}),
        ],
      ),

      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 300,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage(widget.product.image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Gap(15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.product.name, style: AppTextStyle.body()),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 18),
                          Gap(4),
                          Text("4.8 (230)"),
                        ],
                      ),
                    ],
                  ),

                  Gap(5),

                  Text("Ice/Hot", style: TextStyle(color: Colors.grey)),

                  Gap(15),

                  Row(
                    children: [
                      Icon(Icons.coffee, color: AppColor.colorBR),
                      Gap(10),
                      Icon(Icons.cake, color: AppColor.colorBR),
                      Gap(10),
                      Icon(Icons.local_drink, color: AppColor.colorBR),
                    ],
                  ),

                  Gap(20),

                  Text(
                    "Description",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  Gap(5),

                  Text(
                    "A cappuccino is an approximately 150 ml (5 oz) beverage with 25 ml of espresso coffee and 85 ml of fresh milk foam.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  Text(" Read More", style: TextStyle(color: AppColor.colorBR)),

                  Gap(20),

                  Text("Size", style: TextStyle(fontWeight: FontWeight.bold)),

                  Gap(10),

                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: colorsList.length,
                      separatorBuilder: (_, _) => Gap(10),
                      itemBuilder: (context, index) {
                        bool isSelected = selectedIndex == index;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            width: 60,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColor.colorBR
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColor.colorBR),
                            ),
                            child: Text(
                              colorsList[index]['name'],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Orderscreen()),
                );
              },
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: AppColor.colorBR,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart, color: Colors.white),
                    Gap(10),
                    Text(
                      "Buy Now | \$${widget.product.price}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
