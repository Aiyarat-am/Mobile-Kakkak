import 'package:flutter/material.dart';
import '../data/sell_listing_store.dart';
import '../constant/my_constant.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../widgets/app_background.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool pushNotifications = true;
  bool faceId = true;

  void _openMyStore() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const _MyStoreScreen()),
    );
  }

  void _openSupport() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const _SupportChatScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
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
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Inventories',
                          style: subBodyStyle.copyWith(
                            color: const Color(0xFFF3F7FA),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                        child: Column(
                          children: [
                            ValueListenableBuilder<List<SellListing>>(
                              valueListenable: SellListingStore.listings,
                              builder: (context, listings, _) {
                                return ListTile(
                                  leading: CircleAvatar(backgroundColor: Colors.grey[100], child: Icon(Icons.store, color: primaryColor)),
                                  title: Text('My Store', style: menuStyle),
                                  subtitle: Text(
                                    listings.isEmpty
                                        ? 'No cats listed'
                                        : '${listings.length} cats listed',
                                  ),
                                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                                    if (listings.isNotEmpty)
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                                        child: Text(
                                          '${listings.length}',
                                          style: const TextStyle(color: Colors.white, fontSize: 12),
                                        ),
                                      ),
                                    if (listings.isNotEmpty) const SizedBox(width: 8),
                                    const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
                                  ]),
                                  onTap: _openMyStore,
                                );
                              },
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: CircleAvatar(backgroundColor: Colors.grey[100], child: Icon(Icons.support_agent, color: primaryColor)),
                              title: Text('Support', style: menuStyle),
                              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
                              onTap: _openSupport,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Preferences block
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Preferences',
                          style: subBodyStyle.copyWith(
                            color: const Color(0xFFF3F7FA),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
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
              );
            },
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

class _MyStoreScreen extends StatelessWidget {
  const _MyStoreScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('My Store'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2933),
      ),
      body: ValueListenableBuilder<List<SellListing>>(
        valueListenable: SellListingStore.listings,
        builder: (context, listings, _) {
          if (listings.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.pets_outlined, size: 56, color: Colors.black45),
                  SizedBox(height: 12),
                  Text(
                    'No cats listed yet',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 8),
                  Text('Add your first cat from the Sell page.'),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: listings.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = listings[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: _StoreCatImage(imagePath: item.imagePath),
                  ),
                  title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${item.breed} • ${item.gender} • ${item.ageYears} years'),
                  trailing: Text(
                    'THB ${item.priceThb.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _StoreCatImage extends StatelessWidget {
  final String imagePath;

  const _StoreCatImage({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    if (imagePath.startsWith('http')) {
      return Image.network(
        imagePath,
        width: 60,
        height: 60,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }

    return Image.asset(
      imagePath,
      width: 60,
      height: 60,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }

  Widget _fallback() {
    return Container(
      width: 60,
      height: 60,
      color: const Color(0xFFE5E7EB),
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, color: Colors.black45),
    );
  }
}

class _SupportChatScreen extends StatefulWidget {
  const _SupportChatScreen();

  @override
  State<_SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<_SupportChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<_SupportMessage> _messages = [
    _SupportMessage(
      text: 'Hello! This is Support. How can we help you today?',
      isUser: false,
      time: DateTime.now(),
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_SupportMessage(text: text, isUser: true, time: DateTime.now()));
      _messageController.clear();
    });

    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          _SupportMessage(
            text: 'Thanks for contacting us. Admin has received your message and will reply shortly.',
            isUser: false,
            time: DateTime.now(),
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support Chat'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2933),
      ),
      backgroundColor: const Color(0xFFF6F7FB),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final align = message.isUser ? Alignment.centerRight : Alignment.centerLeft;
                final bg = message.isUser ? const Color(0xFF2C5364) : Colors.white;
                final fg = message.isUser ? Colors.white : const Color(0xFF1F2933);

                return Align(
                  alignment: align,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    constraints: const BoxConstraints(maxWidth: 300),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(message.text, style: TextStyle(color: fg, height: 1.35)),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Type your message...',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _sendMessage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2C5364),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(52, 52),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SupportMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  _SupportMessage({required this.text, required this.isUser, required this.time});
}
