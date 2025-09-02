import 'package:flutter/material.dart';
import 'package:ws_skl1/fitures/home/model/item_model.dart';
import 'package:ws_skl1/preference/colors.dart';

class Cardrecommend extends StatefulWidget {
  const Cardrecommend({
    super.key,
    required this.item,
    this.width = 100,
    this.height = 100,
  });

  @override
  State<Cardrecommend> createState() => _CardrecommendState();

  final ItemFoodModel item;
  final double? width;
  final double? height;
}

class _CardrecommendState extends State<Cardrecommend> {
  bool isFavorite = false;
  bool isAdded = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: widget.item.bgColor ?? Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 5), // changes position of shadow
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  child: Image.asset(
                    widget.item.imagepath,
                    height: widget.height,
                    width: widget.width,
                    // fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: MainColor.primary,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.item.price,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: MainColor.primary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isAdded = !isAdded;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: MainColor.primary[800],
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Icon(
                              isAdded ? Icons.check : Icons.add,
                              size: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            right: 10,
            top: 5,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isFavorite = !isFavorite;
                });
              },
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
                color: MainColor.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
