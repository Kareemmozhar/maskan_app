import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              // Header section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.home_work_outlined, color: Colors.purpleAccent, size: 30),
                      const Text(
                        "MASKAN",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                  const Icon(Icons.notifications_active, color: Colors.purple, size: 24),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                children: [ Text(
                  "Welcome, Malak",
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w600,),
                ),],),
               

                
        
              const SizedBox(height: 25),
              // Buttons Row




              Row(
                children: [
                  _buildActionButton("Edit Profile", Icons.edit_outlined, true),
                  const SizedBox(width: 10),
                  _buildActionButton("Settings", Icons.settings_outlined, false),
                ],
              ),
              const SizedBox(height: 30),
              // Property List
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildPropertyCard(
                      "Maadi Apartment - Cairo",
                      "3 Beds",
                      "Available",
                      "\$400,000",
                      Colors.greenAccent,
                      "https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?q=80&w=400",
                    ),



                    const SizedBox(height: 15),
                    _buildPropertyCard(
                      "Townhouse - Tagamoa",
                      "4 Beds",
                      "Leased",
                      "\$550,000",
                      Colors.grey,
                      "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=400",
                    ),


                    const SizedBox(height: 25),
                    // Bottom Section without "Performance Insights"
                    _buildAddAndInsightsSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }


















  Widget _buildActionButton(String title, IconData icon, bool isPrimary) {
    return Expanded(
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF6A1B9A).withOpacity(0.8) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF6A1B9A), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
            const SizedBox(width: 8),
            Icon(icon, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyCard(String title, String beds, String status, String price, Color statusColor, String imageUrl) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(imageUrl, width: 85, height: 75, fit: BoxFit.cover),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(beds, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(width: 4),
                    const Icon(Icons.king_bed_outlined, color: Colors.grey, size: 16),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(status, style: TextStyle(color: statusColor, fontSize: 11)),
                        const SizedBox(width: 4),
                        Icon(Icons.circle, color: statusColor, size: 8),
                      ],
                    ),
                    Text(price, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddAndInsightsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: [
            // Simplified Chart Representation
            Expanded(
              flex: 2,
              child: Container(
                height: 80,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage("https://i.imgur.com/your_graph_placeholder.png"), // استبدل برابط صورة رسم بياني أو CustomPainter
                    fit: BoxFit.contain,
                  ),
                ),
                child: const Icon(Icons.show_chart, color: Colors.purpleAccent, size: 40), 
              ),
            ),
            const SizedBox(width: 10),
            // The Styled Add Property Button from image "Gemini_Generated_Image_h4syroh4syroh4sy.png"
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: ShapeDecoration(
                color: const Color(0xFF6A1B9A).withOpacity(0.9),
                shape: const StadiumBorder(),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Add Property", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                  SizedBox(width: 8),
                  Icon(Icons.add, color: Colors.white, size: 20),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.only(right: 15.0),
          child: Text("Properties Rented: 4/6", style: TextStyle(color: Colors.grey, fontSize: 11)),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.purpleAccent,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: "Bookings"),
          BottomNavigationBarItem(icon: Icon(Icons.email_outlined), label: "Messages"),
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Dashboard"),
        ],
      ),
    );
  }
}