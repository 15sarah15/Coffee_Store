import 'package:coffee_store/Core/Const/App_Color.dart';
import 'package:coffee_store/Core/Const/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Orderscreen extends StatefulWidget {
  const Orderscreen({super.key});

  @override
  State<Orderscreen> createState() => _OrderscreenState();
}

class _OrderscreenState extends State<Orderscreen> {
  final List<String> deliver = ["Deliver", "Pickup"];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Order")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(10),

            Container(
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color.fromARGB(255, 231, 229, 229),
              ),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                separatorBuilder: (context, index) => Gap(0),
                itemCount: deliver.length,
                itemBuilder: (BuildContext context, int index) {
                  bool isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      width: 150,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColor.colorBR
                            : Color.fromARGB(255, 231, 229, 229),

                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        deliver[index],
                        style: AppTextStyle.body(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Gap(20),
            Text(
              "Delivery Address",
              style: AppTextStyle.body(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(20),
            Text("Jl. Kpg Sutoyo", style: AppTextStyle.body()),
            Gap(5),
            Text(
              "Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.",
              style: AppTextStyle.title(),
            ),
            Gap(12),
            Row(
              children: [
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    side: BorderSide(color: Colors.black),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 16, color: Colors.black),
                      Gap(6),
                      Text(
                        "Edit Adress",
                        style: AppTextStyle.body(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Gap(12),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    side: BorderSide(color: Colors.black),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.note_alt, size: 16, color: Colors.black),
                      Gap(6),
                      Text("Add Note", style: AppTextStyle.body(fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
            Gap(7),
            Divider(),
            Gap(7),

            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    "images/Product (1).png",
                    width: 65,
                    height: 65,
                    fit: BoxFit.cover,
                  ),
                ),
                Gap(20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Caffe Mocha", style: AppTextStyle.body()),
                    Text("Deep Foam", style: AppTextStyle.title()),
                  ],
                ),
                Spacer(),

                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 236, 236, 236),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {});
                        },
                        icon: Icon(Icons.remove, size: 18),
                      ),
                      Text("1", style: AppTextStyle.body()),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.add, size: 18),
                      ),
                    ],
                  ),
                ),
                Gap(8),
              ],
            ),
            Gap(8),
            Divider(),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColor.colorWH,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.local_offer_outlined, color: AppColor.colorBR),
                  Gap(10),
                  Text("1 Discount is Applies", style: AppTextStyle.body()),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
            ),
            Gap(9),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Payment Summary",
                  style: AppTextStyle.body(fontWeight: FontWeight.bold),
                ),
                Gap(21),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Price", style: AppTextStyle.body(fontSize: 16)),
                    Text("\$ 4.53", style: AppTextStyle.body(fontSize: 16)),
                  ],
                ),
                Gap(9),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Delivery Fee",
                      style: AppTextStyle.body(fontSize: 16),
                    ),
                    Row(
                      children: [
                        Text(
                          "\$ 2.0",
                          style: AppTextStyle.body(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ).copyWith(decoration: TextDecoration.lineThrough),
                        ),

                        Gap(5),
                        Text("\$ 1.0", style: AppTextStyle.body(fontSize: 16)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
