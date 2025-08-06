import 'package:flutter/material.dart';

void main() {
  runApp(StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: StudentProfilePage(),
    );
  }
}

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: Text('ประวัตินักศึกษา'),
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.person), text: 'ข้อมูลทั่วไป'),
              Tab(icon: Icon(Icons.school), text: 'การศึกษา'),
              Tab(icon: Icon(Icons.build), text: 'ทักษะ'),
              Tab(icon: Icon(Icons.sports_esports), text: 'งานอดิเรก'),
              Tab(icon: Icon(Icons.image), text: 'รูปภาพ'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            GeneralInfoTab(),
            EducationTab(),
            SkillsTab(),
            HobbyTab(),
            ImageTab(),
          ],
        ),
      ),
    );
  }
}

// ----- Tab 1: ข้อมูลทั่วไป -----
class GeneralInfoTab extends StatelessWidget {
  const GeneralInfoTab({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("ชื่อ: ดำรงค์ สุดสังข์", style: TextStyle(fontSize: 18)),
          Text("รหัสนักศึกษา: 116630462027-9", style: TextStyle(fontSize: 18)),
          Text("สาขา: วิศวกรรมคอมพิวเตอร์", style: TextStyle(fontSize: 18)),
          Text("ชั้นปี: ปี 3", style: TextStyle(fontSize: 18)),
          Text(
            "อีเมล: damrong.petchss@gmail.com",
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}

// ----- Tab 2: การศึกษา -----
class EducationTab extends StatelessWidget {
  const EducationTab({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "มัธยม: โรงเรียนชุมชนเทศบาลวัดมณีสถิตกปิฎฐาราม",
            style: TextStyle(fontSize: 18),
          ),
          Text("ปวช.: วิทยาลัยเทคนิคอุทัยธานี", style: TextStyle(fontSize: 18)),
          Text("ปวส.: วิทยาลัยเทคนิคอุทัยธานี", style: TextStyle(fontSize: 18)),
          Text(
            "ปริญญาตรี: มหาวิทยาลัยเทคโยโลยีราชมงคลธัญบุรี",
            style: TextStyle(fontSize: 18),
          ),
          Text("GPA ปัจจุบัน: 3.29", style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

// ----- Tab 3: ทักษะ -----
class SkillsTab extends StatelessWidget {
  const SkillsTab({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "• Programming: Dart, Java, Python",
            style: TextStyle(fontSize: 18),
          ),
          Text("• Mobile Development: Flutter", style: TextStyle(fontSize: 18)),
          Text("• Database: MySQL", style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

// ----- Tab 4: งานอดิเรก -----
class HobbyTab extends StatelessWidget {
  const HobbyTab({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• เล่นดนตรี", style: TextStyle(fontSize: 18)),
          Text("• เล่นเกมออนไลน์", style: TextStyle(fontSize: 18)),
          Text("• อ่านหนังสือพัฒนาตนเอง", style: TextStyle(fontSize: 18)),
          Text("• ปั่นจักรยาน", style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

// ----- Tab 5: รูปภาพ -----
class ImageTab extends StatelessWidget {
  const ImageTab({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Center(
        child: Column(
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            SizedBox(height: 20),
            Text("นายดำรงค์ สุดสังข์", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
