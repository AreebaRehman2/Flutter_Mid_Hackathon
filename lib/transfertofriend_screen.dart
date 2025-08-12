import 'package:flutter/material.dart';
import 'package:quickcash/transfer_successful.dart';

class TransferToFriendsScreen extends StatefulWidget {
  @override
  _TransferToFriendsScreenState createState() =>
      _TransferToFriendsScreenState();
}

class _TransferToFriendsScreenState extends State<TransferToFriendsScreen> {
  TextEditingController phoneController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  int amount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // Moves content up when keyboard appears
      backgroundColor: Color(0xFF6C2DC7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Transfer to Friends"),
        centerTitle: true,
        leading: BackButton(color: Colors.white),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your Balance\nRp 24.321.900',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.purple,
                  ),
                  onPressed: () {},
                  child: Text('Top Up'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Phone Number Input
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: "Input Phone Number",
                        suffixIcon: Icon(Icons.contacts),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 20),

                    // Set Amount
                    Center(
                      child: Column(
                        children: [
                          Text("Set Amount", style: TextStyle(color: Colors.black, fontSize: 18)),
                          Text(
                            "Rp $amount",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Notes
                    Text(
                      "Notes (Optional)",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextField(
                      controller: notesController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: "Write your notes here",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Proceed to Transfer
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (BuildContext context) =>
                                      TransferSuccessful(),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff662AB2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(
                            "Proceed to Transfer",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
