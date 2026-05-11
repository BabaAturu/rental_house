import 'package:flutter/material.dart';

class HostProfileScreen extends StatelessWidget {
  final String hostName;
  final String hostImage;

  const HostProfileScreen({
    super.key,
    required this.hostName,
    required this.hostImage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Host Profile"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Host Header
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(hostImage),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    hostName,
                    style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, size: 20, color: Colors.amber),
                      Text(" 4.95 Rating • ", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("25 Reviews"),
                    ],
                  ),
                ],
              ),
            ),
            
            const Divider(height: 48),

            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatColumn("3", "Years hosting"),
                _buildStatColumn("12", "Properties"),
                _buildStatColumn("98%", "Response rate"),
              ],
            ),

            const Divider(height: 48),

            // About Section
            const Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("About Abeni", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  Text(
                    "I love sharing my beautiful homes in Addis Ababa with travelers from all over the world. I'm a professional host committed to providing great stays for guests.",
                    style: TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Host Listings (Preview)
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Abeni's listings", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) => Container(
                  width: 160,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[200],
                  ),
                  child: const Center(child: Icon(Icons.home_outlined, size: 40)),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}
