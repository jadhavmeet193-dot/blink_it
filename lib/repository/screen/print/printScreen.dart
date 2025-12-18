import 'package:flutter/material.dart';

import '../../../domain/constant/appcolors.dart';
import '../../Uihelper/Widgets.dart';

class printScreen extends StatelessWidget {
  const printScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFBF0CE),
      body: Column(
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
          SizedBox(height: 30),
          Uihelper.CustomText(
            text: 'Print Store',
            textColor: Colors.black,
            textSize: 32,
            fontWeight: FontWeight.w700,
            fontFamily: 'bold',
          ),
          Uihelper.CustomText(
            text: 'Blinkit ensures secure prints at every stage',
            textColor: Color(0xFF9C9C9C),
            textSize: 14,
            fontWeight: FontWeight.w700,
            fontFamily: 'bold',
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: Colors.black12,spreadRadius: 2,blurRadius: 2,offset: Offset(2, 2)
                    )
                  ],
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Uihelper.CustomText(
                            text: 'Documents',
                            textColor: Colors.black,
                            textSize: 14,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'bold',
                          ),
                          SizedBox(height: 5),
                          Uihelper.CustomText(
                            text: '✦ Price starting at rs 3/page',
                            textColor: Color(0xFF9C9C9C),
                            textSize: 12,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'regular',
                          ),
                          SizedBox(height: 3),
                          Uihelper.CustomText(
                            text: '✦ Paper quality: 70 GSM',
                            textColor: Color(0xFF9C9C9C),
                            textSize: 12,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'regular',
                          ),
                          SizedBox(height: 3),
                          Uihelper.CustomText(
                            text: '✦ Single side prints',
                            textColor: Color(0xFF9C9C9C),
                            textSize: 12,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'regular',
                          ),
                          SizedBox(height: 20),
                          Container(
                            height: 40,
                            width: 125,
                            decoration: BoxDecoration(
                              color: Color(0xFF27AF34),
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                            ),
                            child: Center(
                              child: Uihelper.CustomText(
                                text: 'Upload Files',
                                textColor: Colors.white,
                                textSize: 13,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'bold',
                              ),
                            ),
                          ),
                        ],
                      ),
                      Uihelper.CustomImg(img: 'Document.png'),
                    ],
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
