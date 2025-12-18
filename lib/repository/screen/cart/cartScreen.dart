import 'package:blink_it/repository/Uihelper/Widgets.dart';
import 'package:flutter/material.dart';
import '../../../domain/constant/appcolors.dart';

class cartScreen extends StatefulWidget {
  const cartScreen({super.key});

  @override
  State<cartScreen> createState() => _cartScreenState();
}

class _cartScreenState extends State<cartScreen> {
  var searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BackGroundColor,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            /// Header Widget
            Container(
              height: 185,
              width: double.infinity,
              color: Color(0xFFF9D56A),
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  SizedBox(height: 12),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Uihelper.CustomText(
                            text: 'Blinkit in',
                            textColor: Color(0xFF000000),
                            textSize: 12,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'bold',
                          ),
                          SizedBox(
                            height: 33,
                            width: 33,
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.person,
                                color: Colors.black87,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),

                      Uihelper.CustomText(
                        text: '16 minutes',
                        textColor: Color(0xFF000000),
                        textSize: 20,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'bold',
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Uihelper.CustomText(
                            text: 'Home - ',
                            textColor:  Color(0xFF000000),
                            textSize: 12,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'bold',
                          ),
                          Uihelper.CustomText(
                            text: 'Sujal Sharma, Ratanada, Jodhpur (Raj)',
                            textColor:  Color(0xFF000000),
                            textSize: 12,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Regular',
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 12),
                  Uihelper.CustomTextField(Controller: SearchController()),
                ],
              ),
            ),
            SizedBox(height: 12),

            /// Shopping Cart Icon + Text
            Uihelper.CustomImg(img: 'shopping-cart (1) 1.png'),
            SizedBox(height: 12),
            Uihelper.CustomText(
              text: 'Reordering will be easy',
              textColor: Color(0xFF000000),
              textSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'bold',
            ),
            SizedBox(height: 5),
            Text(
              'Items you order will show up here so you can buy\nthem again easily.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF000000),
                fontSize: 10,
                fontWeight: FontWeight.w500,
                fontFamily: 'medium',
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Uihelper.CustomText(
                        text: 'Bestseller',
                        textColor: Color(0xFF000000),
                        textSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'bold',
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Uihelper.CustomBestSellerCard(
                        image: 'milk.png',
                        productname: 'Amul Taaza Toned\nFresh Milk',
                        productprice: '27',
                      ),
                      Uihelper.CustomBestSellerCard(
                        image: 'potato.png',
                        productname: 'Potato (Aloo)',
                        productprice: '37',
                      ),
                      Uihelper.CustomBestSellerCard(
                        image: 'tomato.png',
                        productname: 'Hybrid Tomato',
                        productprice: '40',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
