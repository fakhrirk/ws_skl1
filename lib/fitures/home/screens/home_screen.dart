import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ws_skl1/fitures/home/model/item_model.dart';
import 'package:ws_skl1/fitures/home/screens/foods_detail/food_detail1.dart';
import 'package:ws_skl1/fitures/home/screens/foods_detail/food_detail2.dart';
import 'package:ws_skl1/fitures/home/screens/search_page/search_page.dart';
import 'package:ws_skl1/fitures/home/widgets/card_recommend.dart';
import 'package:ws_skl1/preference/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.name});

  final String? name;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> category = [
    "All",
    "Burger",
    "Mie",
    "Cemilan",
    "Minuman",
    "Ice Cream",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 40, horizontal: 15),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hai ${widget.name}! 👋",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: MainColor.primary,
                ),
              ),
              Text(
                "Mau makan apa hari ini ?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: MainColor.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchPage()),
              );
            },
            child: Container(
              width: 400,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color(0x39686868),
              ),
              child: Row(
                children: [
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 10)),
                  Icon(Icons.search_rounded, color: MainColor.primary),
                  SizedBox(width: 15),
                  Text(
                    "Mau cari sesuatu ?",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 30),
          Image.asset("assets/images_food/poster_header.png"),
          SizedBox(height: 30),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Popular Menu🔥",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: MainColor.primary,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 200,

                child: ListView(
                  clipBehavior: Clip.none,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,

                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPageFood1(),
                          ),
                        );
                      },
                      child: Cardrecommend(
                        item: ItemFoodModel(
                          imagepath: "assets/images_food/burger1.png",
                          name: "Basic Burger",
                          price: "Rp 24.000",
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPageFood1(),
                          ),
                        );
                      },
                      child: Cardrecommend(
                        width: 110,
                        item: ItemFoodModel(
                          imagepath: "assets/images_food/burger2.png",
                          name: "Super Burger",
                          price: "Rp 34.000",
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPageFood1(),
                          ),
                        );
                      },
                      child: Cardrecommend(
                        width: 150,
                        height: 110,
                        item: ItemFoodModel(
                          imagepath: "assets/images_food/mie_skena.png",
                          name: "Mie Skena",
                          price: "Rp 30.000",
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPageFood1(),
                          ),
                        );
                      },
                      child: Cardrecommend(
                        width: 150,
                        height: 110,
                        item: ItemFoodModel(
                          imagepath: "assets/images_food/mie_goreng1.png",
                          name: "Mie Mihu",
                          price: "Rp 28.000",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              SizedBox(
                height: 30,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (BuildContext context, int index) {
                    return Text(
                      category[index],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: MainColor.primary,
                      ),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 26);
                  },
                  itemCount: category.length,
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
          SizedBox(
            height: 200,

            child: ListView(
              clipBehavior: Clip.none,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,

              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPageFood1(),
                      ),
                    );
                  },
                  child: Cardrecommend(
                    width: 150,
                    height: 110,
                    item: ItemFoodModel(
                      imagepath: "assets/images_food/mie_goreng1.png",
                      name: "Mie Mihu",
                      price: "Rp 28.000",
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPageFood1(),
                      ),
                    );
                  },
                  child: Cardrecommend(
                    width: 110,
                    item: ItemFoodModel(
                      imagepath: "assets/images_food/burger2.png",
                      name: "Super Burger",
                      price: "Rp 34.000",
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPageFood1(),
                      ),
                    );
                  },
                  child: Cardrecommend(
                    width: 150,
                    height: 110,
                    item: ItemFoodModel(
                      imagepath: "assets/images_food/mie_skena.png",
                      name: "Mie Skena",
                      price: "Rp 30.000",
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPageFood1(),
                      ),
                    );
                  },
                  child: Cardrecommend(
                    item: ItemFoodModel(
                      imagepath: "assets/images_food/burger1.png",
                      name: "Basic Burger",
                      price: "Rp 24.000",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
