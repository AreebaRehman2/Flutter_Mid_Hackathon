import 'package:flutter/material.dart';
import 'package:quickcash/transfertofriend_screen.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  List transactions = [
    {
      "name": "Alexandria",
      "date": "Yesterday 19:12",
      "amount": "Rp 600.000",
      "imageUrl": "https://randomuser.me/api/portraits/women/1.jpg",
    },
    {
      "name": "Immanuel",
      "date": "May 31, 2023 09:13",
      "amount": "Rp 200.000",
      "imageUrl": "https://randomuser.me/api/portraits/men/2.jpg",
    },
    {
      "name": "Maybank - Alex…",
      "date": "May 13, 2023",
      "amount": "Rp 745.000",
      "imageUrl":
          "https://i.pravatar.cc/150?img=48",
    },
    {
      "name": "Kayshania",
      "date": "April 27, 2023 20:29",
      "amount": "Rp 57.000",
      "imageUrl": "https://randomuser.me/api/portraits/women/3.jpg",
    },
    {
      "name": "BRI - Akhmad…",
      "date": "April 12, 2023 04:18",
      "amount": "Rp 450.000",
      "imageUrl":
          "https://i.pravatar.cc/150?img=65",
    },
    {
      "name": "BRI - Akhmad…",
      "date": "April 12, 2023 04:18",
      "amount": "Rp 450.000",
      "imageUrl":
          "https://i.pravatar.cc/150?img=12",
    },
    {
      "name": "Ibrahimi",
      "date": "April 12, 2023 04:18",
      "amount": "Rp 128.000",
      "imageUrl": "https://randomuser.me/api/portraits/men/4.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff662AB2),
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 12),
        backgroundColor: Color(0xff662AB2),

        leading: Icon(Icons.arrow_back, color: Colors.white),
        title: Center(
          child: Text("Transfer", style: TextStyle(color: Colors.white)),
        ),
        actions: [Icon(Icons.question_mark, color: Colors.white)],
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=>TransferToFriendsScreen()));
                    },
                    child: customicon3(Icons.group, "Transfer to Friends")),
                  customicon3(Icons.house_outlined, "Transfer to Bank"),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 185.0),
              child: Text(
                "Latest Transfer",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                      transactions[index]["imageUrl"],
                    ),
                  ),
                  title: Text(
                    style: TextStyle(fontWeight: FontWeight.bold),
                    transactions[index]["name"],
                  ),
                  subtitle: Text(transactions[index]["date"]),
                  trailing: Text(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    transactions[index]["amount"],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

Widget customicon3(icon, iconnameee) {
  return Container(
    height: 110,
    width: 150,
    color: Color(0xffF9F5FE),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Color(0xff662AB2)),
        SizedBox(height: 10),
        Text(iconnameee,style: TextStyle(color: Colors.black),),
      ],
    ),
  );
}
