import 'package:flutter/material.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  String selectedMonth = "June";
  String selectedYear = "2026";

  final List<String> months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  final List<String> years = ["2024", "2025", "2026"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),

      //  appBar: AppBar(title: const Text("Earnings")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "Total Earnings",
                            style: TextStyle(color: Colors.white70),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            "₹84,500",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: selectedMonth,

                            items: months.map((month) {
                              return DropdownMenuItem(
                                value: month,
                                child: Text(month),
                              );
                            }).toList(),

                            onChanged: (value) {
                              setState(() {
                                selectedMonth = value!;
                              });
                            },
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: selectedYear,

                            items: years.map((year) {
                              return DropdownMenuItem(
                                value: year,
                                child: Text(year),
                              );
                            }).toList(),

                            onChanged: (value) {
                              setState(() {
                                selectedYear = value!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    /// SERVICE PERFORMANCE
                    const Text(
                      "Service Performance",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Card(
                      child: Column(
                        children: [
                          _performanceTile(
                            "Pooja Services",
                            45,
                            Icons.temple_hindu,
                          ),

                          _performanceTile(
                            "Homam Services",
                            28,
                            Icons.local_fire_department,
                          ),

                          _performanceTile("Life Events", 12, Icons.favorite),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    _transactionCard(
                      "Rajesh Kumar",
                      "Ganesh Homam",
                      "08 Jun 2026",
                      "₹46,000",
                    ),

                    _transactionCard(
                      "Priya Devi",
                      "Satyanarayana Pooja",
                      "09 Jun 2026",
                      "₹12,500",
                    ),

                    _transactionCard(
                      "Vijay Rajan",
                      "Rudra Homam",
                      "14 Jun 2026",
                      "₹55,000",
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Withdrawal Request Submitted"),
                            ),
                          );
                        },

                        child: const Text("Withdraw Earnings"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _performanceTile(String title, int count, IconData icon) {
    return ListTile(
      leading: Icon(icon),

      title: Text(title),

      trailing: Text(
        count.toString(),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _transactionCard(
    String customer,
    String event,
    String date,
    String amount,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),

      child: ListTile(
        title: Text(customer),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [Text(event), Text(date)],
        ),

        trailing: Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}
