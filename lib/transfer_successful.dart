import 'package:flutter/material.dart';
import 'package:quickcash/home_page.dart';

class TransferSuccessful extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF6C2DC7), 
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              const SizedBox(height: 70),

              // White container with overlapping green circle
              Stack(
                clipBehavior: Clip.none, 
                children: [
                  // White container
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    padding: EdgeInsets.fromLTRB(20, 60, 20, 20), 
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 16),

                        // Transfer Successful
                        Text(
                          "Transfer Successful",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 4),

                        // Subtitle
                        Text(
                          "Your transaction was successful",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Amount
                        Text(
                          "Rp 200.000",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),

                         Text(
                          "Send to",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Recipient Info
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundImage: NetworkImage(
                                'https://i.pravatar.cc/150?img=3',
                              ),
                            ),
                            const SizedBox(width: 14),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Abdul Mustakim",
                                  style: TextStyle( color: Colors.black,
                                      fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                Text(
                                  "+62 12345678910",
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                              ],
                            )
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Transaction Details Title
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Transaction Details",
                            style: TextStyle(color: Colors.black,
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Details Rows
                        detailItem("Payment", "Rp 200.000"),
                        detailItem("Date", "June 12, 2023"),
                        detailItem("Time", "20:32"),
                        detailItem("Reference Number", "QOIU-0012-ADFE-2234"),
                        detailItem("Fee", "Rp 0"),

                        const SizedBox(height: 16),
                        

                        const SizedBox(height: 8),

                        // Total Payment
                        detailItem("Total Payment", "Rp 200.000",
                            bold: true, color: Color(0xFF6C2DC7)),
                      ],
                    ),
                  ),

                  
                  Positioned(
                    top: -40, 
                    left: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.check, color: Colors.white, size: 40),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Share Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    minimumSize: Size(double.infinity, 50),
                  ),
                  child: Text(
                    "Share",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Back to Home Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=> QuickCashApp()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Color(0xFF6C2DC7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    minimumSize: Size(double.infinity, 50),
                  ),
                  child: Text(
                    "Back to Home",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget detailItem(String label, String value,
      {bool bold = false, Color color = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: bold ? color : Colors.grey[600],
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: bold ? color : Colors.black,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
