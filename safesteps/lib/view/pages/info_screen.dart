import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:path/path.dart';

class SafetyTipsView extends StatelessWidget {
  const SafetyTipsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Safety Guide'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSafetyCard(
              icon: FontAwesome5Solid.shield_alt,
              color: Colors.purple,
              title: "Prevention Tips",
              tips: const [
                "Always share your live location with trusted contacts",
                "Avoid isolated areas, especially at night",
                "Keep emergency numbers on speed dial",
                "Trust your instincts - if something feels wrong, leave",
              ],
            ),
            
            const SizedBox(height: 20),
            
            _buildSafetyCard(
              icon: FontAwesome5Solid.exclamation_triangle,
              color: Colors.orange,
              title: "In Emergency",
              tips: const [
                "Press and hold the emergency button for 3 seconds",
                "The app will alert your contacts with your location",
                "Audio recording will start automatically as evidence",
                "Try to reach a crowded area if possible",
              ],
            ),
            
            const SizedBox(height: 20),
            
            _buildSafetyCard(
              icon: FontAwesome5Solid.first_aid,
              color: Colors.red,
              title: "Self-Defense",
              tips: const [
                "Aim for vulnerable spots: eyes, nose, throat, groin",
                "Use your elbows and knees - they're your strongest weapons",
                "Shout 'Fire!' instead of 'Help' - gets more attention",
                "Carry a personal alarm or whistle",
              ],
            ),
            
            const SizedBox(height: 20),
            
            _buildSafetyCard(
              icon: FontAwesome5Solid.mobile_alt,
              color: Colors.blue,
              title: "App Features",
              tips: const [
                "One-tap emergency alert with location sharing",
                "Automatic audio recording during emergencies",
                "Discreet fake call feature to escape situations",
                "Safety network of trusted contacts",
              ],
            ),
            
            const SizedBox(height: 30),
            
            _buildQuickActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSafetyCard({
    required IconData icon,
    required Color color,
    required String title,
    required List<String> tips,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...tips.map((tip) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4, right: 8),
                    child: Icon(Icons.circle, size: 8, color: Colors.grey),
                  ),
                  Expanded(
                    child: Text(
                      tip,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButtons(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Quick Actions",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildActionButton(
              context,
              icon: Icons.local_police,
              label: "Police",
              color: Colors.blue,
              onTap: () => _callEmergencyNumber("100"),
            ),
            _buildActionButton(
              context,
              icon: Icons.medical_services,
              label: "Ambulance",
              color: Colors.red,
              onTap: () => _callEmergencyNumber("108"),
            ),
            _buildActionButton(
              context,
              icon: Icons.contacts,
              label: "Trusted Contacts",
              color: Colors.green,
              onTap: () => _openTrustedContacts(context),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.3), width: 2),
            ),
            child: Icon(icon, size: 28, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _callEmergencyNumber(String number) {
    // Implement phone call functionality
    // url_launcher can be used: launch("tel:$number");
    ScaffoldMessenger.of(context as BuildContext).showSnackBar(
      SnackBar(content: Text("Calling $number...")),
    );
  }

  void _openTrustedContacts(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(
      builder: (context) => const TrustedContactsView(),
    ));
  }
}

class TrustedContactsView extends StatelessWidget {
  const TrustedContactsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trusted Contacts'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildAddContactCard(context),
          const SizedBox(height: 20),
          _buildContactItem(
            name: "Mom",
            number: "+1 555-0102",
            relation: "Parent",
          ),
          _buildContactItem(
            name: "Sarah (Best Friend)",
            number: "+1 555-0134",
            relation: "Friend",
          ),
          _buildContactItem(
            name: "Local Police",
            number: "100",
            relation: "Emergency",
          ),
        ],
      ),
    );
  }

  Widget _buildAddContactCard(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _showAddContactDialog(context),
        child: const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(Icons.person_add_alt_1, size: 40, color: Colors.blue),
              SizedBox(height: 10),
              Text(
                "Add Trusted Contact",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem({
    required String name,
    required String number,
    required String relation,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.purple.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.person, color: Colors.purple),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(number),
            const SizedBox(height: 4),
            Chip(
              label: Text(relation),
              backgroundColor: Colors.grey[100],
              labelStyle: const TextStyle(fontSize: 12),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.message, color: Colors.green),
              onPressed: () => _sendSms(number),
            ),
            IconButton(
              icon: const Icon(Icons.call, color: Colors.blue),
              onPressed: () => _callNumber(number),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Trusted Contact"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: "Relation",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              // Save contact logic
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _callNumber(String number) {
    // Implement phone call
    ScaffoldMessenger.of(context as BuildContext).showSnackBar(
      SnackBar(content: Text("Calling $number...")),
    );
  }

  void _sendSms(String number) {
    // Implement SMS
    ScaffoldMessenger.of(context as BuildContext).showSnackBar(
      SnackBar(content: Text("Messaging $number...")),
    );
  }
}