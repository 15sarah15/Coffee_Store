import 'package:coffee_store/Core/Const/App_Color.dart';
import 'package:coffee_store/Core/Const/app_text_style.dart';
import 'package:coffee_store/Feature/Detail_Item/Views/DetailsScreen.dart';
import 'package:coffee_store/Feature/HomePages/Widgets/Product_Card.dart';
import 'package:coffee_store/Feature/HomePages/Widgets/product_List.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  int currentIndex = 0;

  List<String> category = ["All Coffee", "Machiato", "Latte", "Americano"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 280,
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 60,
                ),
                color: AppColor.primaryBL,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Location", style: AppTextStyle.title()),
                    Gap(8),

                    Row(
                      children: [
                        Text(
                          "Bilzen, Tanjungbalai",
                          style: AppTextStyle.body(
                            color: AppColor.colorWH,
                            fontSize: 16,
                          ),
                        ),
                        Gap(5),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),

                    Gap(25),

                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.search, color: Colors.white),
                                  Gap(12),
                                  Text(
                                    "Search coffee",
                                    style: AppTextStyle.title(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Gap(15),

                        Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            color: AppColor.colorBR,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(Icons.tune, color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 220,
                right: 30,
                child: Stack(
                  children: [
                    Container(
                      height: 140,
                      width: 330,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: AssetImage("images/Banner 1.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    Positioned(
                      left: 16,
                      top: 13,
                      child: Image.asset(
                        "images/Detail Promo.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Gap(100),

          SizedBox(
            height: 45,
            width: double.infinity,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) => Gap(20),
              itemCount: category.length,
              itemBuilder: (context, index) {
                bool isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.colorBR
                              : AppColor.colorWH,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          category[index],
                          style: AppTextStyle.title().copyWith(
                            color: isSelected
                                ? AppColor.colorWH
                                : AppColor.primaryBL,
                          ),
                        ),
                      ),
                      Gap(4),
                    ],
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: SafeArea(
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    image: product.image,
                    name: product.name,
                    brand: product.brand,
                    price: product.price.toString(),
                    bgColor: product.bgColor,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailProduct(product: product),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        currentIndex: currentIndex,

        selectedItemColor: AppColor.colorBR,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: GestureDetector(onTap: () {}, child: Icon(Icons.home)),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ""),
        ],
      ),
    );
  }
}
