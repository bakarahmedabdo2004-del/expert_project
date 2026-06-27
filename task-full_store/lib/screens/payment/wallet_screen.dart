import 'package:flutter/material.dart';


class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  WalletPageState createState() => WalletPageState();
}

class WalletPageState extends State<WalletPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final walletController = TextEditingController();

  bool submitted = false;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    walletController.dispose();
    super.dispose();
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        submitted = true;
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardPage(name: nameController.text),
        ),
      );

      nameController.clear();
      phoneController.clear();
      emailController.clear();
      walletController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f7fb),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 15,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Icon
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Color(0xff2563eb),
                    child: Icon(
                      Icons.account_balance_wallet,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "E-Wallet Details",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff2563eb),
                    ),
                  ),

                  SizedBox(height: 20),

                  buildInput(
                    controller: nameController,
                    label: "Full Name",
                    icon: Icons.person,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Name is required";
                      }
                      return null;
                    },
                  ),

                  buildInput(
                    controller: phoneController,
                    label: "Phone Number",
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Phone is required";
                      }
                      if (!RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
                        return "Enter valid phone number";
                      }
                      return null;
                    },
                  ),

                  buildInput(
                    controller: emailController,
                    label: "Email",
                    icon: Icons.email,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email is required";
                      }
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                        return "Enter valid email";
                      }
                      return null;
                    },
                  ),

                  buildInput(
                    controller: walletController,
                    label: "Wallet ID",
                    icon: Icons.account_balance_wallet,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Wallet ID is required";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: submitForm,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                      backgroundColor: Color(0xff2563eb),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text("Submit"),
                  ),

                  SizedBox(height: 15),

                  if (submitted)
                    Text(
                      "✅ Your data has been submitted successfully!",
                      style: TextStyle(color: Colors.green),
                      textAlign: TextAlign.center,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Color(0xfff5f7fb),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Color(0xff2563eb)),
          ),
        ),
      ),
    );
  }
}

// ================= DASHBOARD =================

class DashboardPage extends StatelessWidget {
  final String name;

  const DashboardPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f7fb),
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Color(0xff2563eb),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Welcome Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xff2563eb),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                "Welcome, $name 👋",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

            SizedBox(height: 20),

            Row(
              children: [
                buildCard("Balance", "1200 EGP", Icons.account_balance_wallet),
                SizedBox(width: 10),
                buildCard("Transactions", "15", Icons.swap_horiz),
              ],
            ),

            SizedBox(height: 10),

            Row(
              children: [
                buildCard("Send Money", "", Icons.send),
                SizedBox(width: 10),
                buildCard("Receive", "", Icons.call_received),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, color: Color(0xff2563eb), size: 30),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            if (value.isNotEmpty)
              Text(value, style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
