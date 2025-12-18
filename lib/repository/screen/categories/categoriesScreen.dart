import 'package:flutter/material.dart';
import '../../../domain/constant/appcolors.dart';
import '../../Uihelper/Widgets.dart';

class categoriesScreen extends StatefulWidget {
  const categoriesScreen({super.key});

  @override
  State<categoriesScreen> createState() => _categoriesScreenState();
}

class _categoriesScreenState extends State<categoriesScreen> {
  /// Grocery & Kitchen Data
  var arrGroceryAndKitchenProductImage1 = [
    'gk1.png',
    'gk2.png',
    'gk3.png',
    'gk4.png',
  ];
  var arrGroceryAndKitchenProductImage2 = [
    'gk5.png',
    'gk6.png',
    'gk7.png',
    'gk8.png',
  ];

  var arrGroceryAndKitchenProductName1 = [
    'Vegetables &\nFruits',
    'Atta, Dal &\nRice',
    'Oil, Ghee &\nMasala',
    'Dairy, Bread &\nMilk',
  ];
  var arrGroceryAndKitchenProductName2 = [
    'Dry Fruits &\nCereals',
    'Kitchen &\nAppliances',
    'Tea &\nCoffees',
    'Ice Creams &\nmuch more',
  ];

  /// Snacks & Drinks Data
  var arrSnacksAndDrinksProductImage = [
    'sd1.png',
    'sd2.png',
    'sd3.png',
    'sd4.png',
  ];
  var arrSnacksAndDrinksProductName = [
    'Chips &\nNamkeens',
    'Sweets &\nChocalates',
    'Drinks &\nJuices',
    'Sauces &\nreads',
  ];

  /// Household Essentials Data
  var arrHouseholdAndEssentialsProductImage = [
    'he1.png',
    'he2.png',
    'he3.png',
    'he4.png',
  ];
  var arrHouseholdAndEssentialsProductName = [
    'Surf Exel',
    'Body soup',
    'Lotion',
    'Sofa',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BackGroundColor,
      body: SingleChildScrollView(scrollDirection: Axis.vertical,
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

            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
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
                                    img: arrGroceryAndKitchenProductImage1[index]
                                        .toString(),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              arrGroceryAndKitchenProductName1[index].toString(),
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
                      itemCount: arrGroceryAndKitchenProductName1.length,
                    ),
                  ),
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
                                    img: arrGroceryAndKitchenProductImage2[index]
                                        .toString(),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              arrGroceryAndKitchenProductName2[index].toString(),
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
                      itemCount: arrGroceryAndKitchenProductName2.length,
                    ),
                  ),

                  /// Snacks & Drinks
                  Row(
                    children: [
                      Uihelper.CustomText(
                        text: 'Snacks & Drinks',
                        textColor: Colors.black,
                        textSize: 14,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'bold',
                      ),
                    ],
                  ), SizedBox(height: 10),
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
                                    img: arrSnacksAndDrinksProductImage[index]
                                        .toString(),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              arrSnacksAndDrinksProductName[index].toString(),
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
                      itemCount: arrSnacksAndDrinksProductImage.length,
                    ),
                  ),
               

                  /// Household Essentials
                  Row(
                    children: [
                      Uihelper.CustomText(
                        text: 'Household Essentials',
                        textColor: Colors.black,
                        textSize: 14,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'bold',
                      ),
                    ],
                  ), SizedBox(height: 10),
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
                                    img:
                                        arrHouseholdAndEssentialsProductImage[index]
                                            .toString(),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              arrHouseholdAndEssentialsProductName[index]
                                  .toString(),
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
                      itemCount: arrSnacksAndDrinksProductImage.length,
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
