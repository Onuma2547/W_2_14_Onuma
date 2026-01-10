import 'package:flutter/material.dart';

class Square extends StatefulWidget {
  const Square({super.key});

  @override
  State<Square> createState() => SquareState();
}

class SquareState extends State<Square> {
  int _width = 0;
  int _length = 0;
  int _hight = 0;
  int _area = 0;

  TextEditingController _widthCtrl = TextEditingController();
  TextEditingController _lengthCtrl = TextEditingController();
  TextEditingController _hightCtrl = TextEditingController();

  void _calReg() {
    _width = int.tryParse(_widthCtrl.text) ?? 0;
    _length = int.tryParse(_lengthCtrl.text) ?? 0;
    _hight = int.tryParse(_hightCtrl.text) ?? 0;
    setState(() {
      _area = _width * _length * _hight;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'คำนวณปริมาตรสี่เหลี่ยม',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent[100],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: 20),

              // กล่องแสดงผล
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),

                ),
                child: Column(
                  children: [
                     Icon(
                      Icons.crop_square_outlined,
                      size: 50,
                      color: Colors.pinkAccent,
                    ),
                    SizedBox(height: 15),

                    Text(
                      'กว้าง $_width ม. × ยาว $_length ม. × สูง $_hight ม.',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'พื้นที่: $_area ลบ.ม.',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent,
                      ),
                    ),
                  ],
                ),
              ),

               SizedBox(height: 30),

              // TextField ความกว้าง
              TextField(
                controller: _widthCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'ความกว้าง',
                  hintText: 'กรอกความกว้าง (เมตร)',
                  prefixIcon: Icon(Icons.straighten, color: Colors.pinkAccent),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.pink, width: 2),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              SizedBox(height: 20),

              // TextField ความยาว
              TextField(
                controller: _lengthCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'ความยาว',
                  hintText: 'กรอกความยาว (เมตร)',
                  prefixIcon: Icon(Icons.straighten, color: Colors.pink),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.pinkAccent, width: 2),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),

              SizedBox(height: 30),
              TextField(
                controller: _hightCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'ความสูง',
                  hintText: 'กรอกความสูง (เมตร)',
                  prefixIcon: Icon(Icons.straighten, color: Colors.pink),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.pinkAccent, width: 2),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 30),
              // ปุ่มคำนวณ
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _calReg,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent[100],
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calculate_sharp, size: 24),
                      SizedBox(width: 10),
                      Text(
                        'คำนวณปริมาตรสี่เหลี่ยม',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}