import 'package:blink_it/domain/constant/appcolors.dart';
import 'package:flutter/material.dart';

import '../../Uihelper/Widgets.dart';

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  /// Grocery & Kitchen Data
  var arrGroceryAndKitchenProductImage = [
    'gk1.png',
    'gk2.png',
    'gk3.png',
    'gk4.png',
  ];
  var arrGroceryAndKitchenProductName = [
    'Vegetables &\nFruits',
    'Atta, Dal &\nRice',
    'Oil, Ghee &\nMasala',
    'Dairy, Bread &\nMilk',
  ];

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
              color: Color(0xFFF03737),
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
                            textColor: Color(0xFFFFFFFF),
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
                        textColor: Color(0xFFFFFFFF),
                        textSize: 20,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'bold',
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Uihelper.CustomText(
                            text: 'Home - ',
                            textColor: Color(0xFFFFFFFF),
                            textSize: 12,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'bold',
                          ),
                          Uihelper.CustomText(
                            text: 'Sujal Sharma, Ratanada, Jodhpur (Raj)',
                            textColor: Color(0xFFFFFFFF),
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

            Container(
              height: 205,
              width: double.infinity,

              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Color(0xFFF03737),
                border: Border(
                  top: BorderSide(color: Colors.white38, width: 2),
                ),
              ),
              child: Column(
                children: [
                  /// Mega Sale Offer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        height: 50,
                        child: Uihelper.CustomImg(img: 'cracker1.png'),
                      ),
                      SizedBox(
                        height: 30,
                        child: Uihelper.CustomImg(img: 'cracker2.png'),
                      ),
                      Uihelper.CustomText(
                        text: 'Festival Mega Sale',
                        textColor: Color(0xFFFFFFFF),
                        textSize: 15,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'bold',
                      ),

                      SizedBox(
                        height: 30,
                        child: Uihelper.CustomImg(img: 'cracker2.png'),
                      ),
                      SizedBox(
                        height: 50,
                        child: Uihelper.CustomImg(img: 'cracker1.png'),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Uihelper.CustomMegaSaleCard(
                          image: 'mega sale 1.png',
                          items: 'Lights, Diyas & Candles',
                        ),
                        Uihelper.CustomMegaSaleCard(
                          image: 'mega sale 2.png',
                          items: 'Diwali & Gifts',
                        ),
                        Uihelper.CustomMegaSaleCard(
                          image: 'mega sale 3.png',
                          items: 'Appliances & Gadgets',
                        ),
                        Uihelper.CustomMegaSaleCard(
                          image: 'mega sale 4.png',
                          items: 'Home & Living',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// Again Best Seller Row
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Uihelper.CustomText(
                        text: 'Every item at 79 Rupees',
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
                        image: 'candle.png',
                        productname: 'Golden Glass\nWooden Lid\nCandle (Oudh)',
                        productprice: '79',
                      ),
                      Uihelper.CustomBestSellerCard(
                        image: 'snacks.png',
                        productname: 'Bikaji Bhujia',
                        productprice: '79',
                      ),
                      Uihelper.CustomBestSellerCard(
                        image: 'sweets.png',
                        productname: 'Royal Gulab\nJamun By Bikano',
                        productprice: '79',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  /// Categories Card
                  Row(
                    children: [
                      Uihelper.CustomText(
                        text: 'Grocery & Kitchen',
                        textColor: Colors.black,
                        textSize: 14,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'bold',
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 130,
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Container(
                                height: 78,
                                width: 71,
                                decoration: BoxDecoration(
                                  color: Color(0xFFD9EBEB),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                ),
                                child: Center(
                                  child: Uihelper.CustomImg(
                                    img: arrGroceryAndKitchenProductImage[index]
                                        .toString(),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              arrGroceryAndKitchenProductName[index].toString(),
                              style: TextStyle(
                                color: Color(0xFF000000),
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'regular',
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        );
                      },
                      scrollDirection: Axis.horizontal,
                      itemCount: arrGroceryAndKitchenProductName.length,
                    ),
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
