import 'package:flutter/material.dart';


// จุดเริ่มต้นของโปรแกรม Flutter
void main() {
  runApp(const MyApp());
}


// คลาสหลักของแอปพลิเคชัน
class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // กำหนดชื่อแอป
      title: 'My Social Profile',

      // กำหนดธีมสีของแอป
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),

      // กำหนดหน้าแรกของแอป
      home: const HomePage(),
    );
  }
}


// หน้าหลักของแอปพลิเคชัน
class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(


      // -------------------------------
      // 1. ส่วน AppBar ด้านบน
      // -------------------------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,

        // ชื่อบัญชีผู้ใช้
        title: const Text(
          'gifchrp',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),


        // ไอคอนเมนูด้านขวาบน
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.menu,
              color: Colors.black,
            ),
            iconSize: 30,
          ),
        ],
      ),


      // ใช้ SingleChildScrollView เพื่อให้เลื่อนหน้าจอได้
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            // -------------------------------
            // 2. ส่วนรูปโปรไฟล์และสถิติ
            // -------------------------------
            Padding(
              padding: const EdgeInsets.all(12),


              child: Row(
                children: [


                  // รูปโปรไฟล์จากอินเทอร์เน็ต
                  CircleAvatar(
                    radius: 38,
                    backgroundImage:
                    NetworkImage('http://e-sis.e-tech.ac.th/etech/Moduls/studentPhotos/photo/2569/6931826190242.jpg'),
                  ),


                  const SizedBox(width: 25),


                  // แสดงจำนวนโพสต์ ผู้ติดตาม และกำลังติดตาม
                  Expanded(
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceAround,
                      children: [


                        // จำนวนโพสต์
                        const Column(
                          children: [
                            Text(
                              '24',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('โพสต์'),
                          ],
                        ),


                        // จำนวนผู้ติดตาม
                        const Column(
                          children: [
                            Text(
                              '1.1M',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('ผู้ติดตาม'),
                          ],
                        ),


                        // จำนวนกำลังติดตาม
                        const Column(
                          children: [
                            Text(
                              '300',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text('กำลังติดตาม'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),


            // -------------------------------
            // 3. ส่วนชื่อและคำอธิบายโปรไฟล์
            // -------------------------------
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                  // ชื่อนักศึกษา
                  Text(
                    'GZ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),


                  SizedBox(height: 5),


                  // คำอธิบายหรือแคปชัน
                  Text(
                    'แอมแฮปปี้',
                    style: TextStyle(fontSize: 13),
                  ),

                  Text(
                    'เป็นคนดีของสังคม',
                    style: TextStyle(fontSize: 13),
                  ),


                  Text(
                    'Flutter Developer 💙',
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 12),


            // -------------------------------
            // 4. ส่วนปุ่มติดตามและปุ่มข้อความ
            // -------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: Row(
                children: [


                  // ปุ่มติดตามแบบทึบ
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // ทำงานเมื่อกดปุ่มติดตาม
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text('ติดตาม'),
                    ),
                  ),


                  const SizedBox(width: 8),


                  // ปุ่มข้อความแบบมีเส้นขอบ
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // ทำงานเมื่อกดปุ่มข้อความ
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: const BorderSide(
                          color: Colors.grey,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text('ข้อความ'),
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 12),


            // -------------------------------
            // 5. ส่วน Tab Bar ไอคอนด้านบนรูปภาพ
            // -------------------------------
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [


                // ไอคอนรูปตาราง
                Icon(
                  Icons.grid_on,
                  size: 25,
                  color: Colors.black,
                ),


                // ไอคอนรูปโปรไฟล์
                Icon(
                  Icons.person_outline,
                  size: 25,
                  color: Colors.grey,
                ),
              ],
            ),


            const SizedBox(height: 10),


            // -------------------------------
            // 6. ส่วนแสดงรูปภาพ 3 ภาพ
            // ใช้รูปภาพจากอินเทอร์เน็ต
            // -------------------------------
            Row(
              children: [


                // รูปภาพที่ 1
                Expanded(
                  child: Image.network(
                    'https://www.maetoi.com/wp-content/uploads/2023/08/colorful-fruits-tasty-fresh-ripe-juicy-white-desk.webp',
                    height: 150,
                    fit: BoxFit.cover,


                    // แสดงไอคอนเมื่อโหลดรูปไม่สำเร็จ
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 150,
                        child: Icon(Icons.broken_image),
                      );
                    },
                  ),
                ),


                // รูปภาพที่ 2
                Expanded(
                  child: Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhbXlZB4jdb2yuIS2ZHxiZJdaIASg6VSNVCwuI8ZCW7_mdyN8GGLd6_MOh&s=10',
                    height: 150,
                    fit: BoxFit.cover,


                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 150,
                        child: Icon(Icons.broken_image),
                      );
                    },
                  ),
                ),


                // รูปภาพที่ 3
                Expanded(
                  child: Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ301GIqbYO8uYrDhgl_NVFwdMNsc6chmIxEgmGF_T0yIJWKnllnGGF8KiU&s=10',
                    height: 150,
                    fit: BoxFit.cover,


                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 150,
                        child: Icon(Icons.broken_image),
                      );
                    },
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
;