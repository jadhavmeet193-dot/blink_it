import 'package:flutter/material.dart';

class Uihelper {
  static CustomImg({required String img}) {
    return Image.asset('assets/images/$img');
  }

  static CustomText({
    required String text,
    required Color textColor,
    required double textSize,
    required FontWeight fontWeight,
    String? fontFamily,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: textColor,
        fontSize: textSize,
        fontWeight: fontWeight,
        fontFamily: fontFamily ?? "regular",
      ),
    );
  }

  static CustomTextField({required TextEditingController Controller}) {
    return Container(
      height: 38,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.all(Radius.circular(10)),
        border: Border.all(color: Color(0xFFC5C5C5)),
      ),
      child: TextField(
        textAlignVertical: TextAlignVertical.center,
        textAlign: TextAlign.start,
        decoration: InputDecoration(
          prefixIcon: Uihelper.CustomImg(img: 'search.png'),
          hintText: 'Search "Ice - Cream"',
          hintStyle: TextStyle(
            color: Color(0xFF9C9C9C),
            fontFamily: 'regular',
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          ///contentPadding: EdgeInsets.symmetric(vertical: 14),
          suffixIcon: Uihelper.CustomImg(img: 'mic 1.png'),
          border: InputBorder.none,
        ),
      ),
    );
  }

  static CustomBestSellerCard({
    required String image,
    required String productname,
    required String productprice,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset('assets/images/$image'),
              Padding(
                padding: const EdgeInsets.only(top: 95, left: 65),
                child: Container(
                  height: 20,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Color(0xFF27AF34)),
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  child: Center(
                    child: Text(
                      'Add',
                      style: TextStyle(color: Color(0xFF27AF34), fontSize: 8),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Uihelper.CustomText(
            text: productname,
            textColor: Color(0xFF000000),
            textSize: 10,
            fontWeight: FontWeight.w400,
            fontFamily: 'regular',
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(right: 65),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Uihelper.CustomImg(img: 'dollar.png'),
                Uihelper.CustomText(
                  text: productprice,
                  textColor: Color(0xFF000000),
                  textSize: 12,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'bold',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static CustomMegaSaleCard({required String image, required String items}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        height: 105,
        width: 86,
        decoration: BoxDecoration(
          color: Color(0xFFEAD3D3),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.only(top: 20),
                  child: Image.asset('assets/images/$image', height: 65),
                ),
                Text(
                  items,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'regular',
                    color: Color(0xFF000000),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

}
