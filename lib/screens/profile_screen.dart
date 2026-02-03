import 'package:flutter/material.dart';
import '../constant/my_constant.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool pushNotifications = true;
  bool faceId = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(gradient: blueGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            child: Column(
              children: [
                // Top profile card
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: Colors.green[100],
                        child: const CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage('https://m.media-amazon.com/images/I/81NWe+A0VBL._AC_UL320_.jpg'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('CatCat', style: headerStyle.copyWith(fontSize: 20, color: Colors.black)),
                      const SizedBox(height: 6),
                      Text('s6603051624113@kmutnb.ac.th', style: subBodyStyle.copyWith(color: Colors.black54)),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        ),
                        child: const Text('Edit profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Inventories block
                Align(alignment: Alignment.centerLeft, child: Text('Inventories', style: subBodyStyle.copyWith(color: Colors.white70))),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.grey[100], child: Icon(Icons.store, color: primaryColor)),
                        title: Text('My stores', style: menuStyle),
                        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                            child: const Text('2', style: TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
                        ]),
                        onTap: () {},
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.grey[100], child: Icon(Icons.support_agent, color: primaryColor)),
                        title: Text('Support', style: menuStyle),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Preferences block
                Align(alignment: Alignment.centerLeft, child: Text('Preferences', style: subBodyStyle.copyWith(color: Colors.white70))),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      SwitchListTile.adaptive(
                        title: Text('Push notifications', style: menuStyle),
                        secondary: const Icon(Icons.notifications_outlined, color: Colors.black54),
                        value: pushNotifications,
                        onChanged: (v) => setState(() => pushNotifications = v),
                      ),
                      const Divider(height: 1),
                      SwitchListTile.adaptive(
                        title: Text('Face ID', style: menuStyle),
                        secondary: const Icon(Icons.face, color: Colors.black54),
                        value: faceId,
                        onChanged: (v) => setState(() => faceId = v),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.pin, color: Colors.black54),
                        title: Text('PIN Code', style: menuStyle),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
                        onTap: () {},
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.logout, color: Colors.red),
                        title: Text('Logout', style: dangerStyle),
                        onTap: () {
                          Navigator.pushReplacementNamed(context, '/signin');
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),

      /// Bottom Navigation
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 3,
        onTap: (_) {},
      ),
    );
  }
}
