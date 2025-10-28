import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class Mainhome extends StatefulWidget {
  const Mainhome({Key? key}) : super(key: key);

  @override
  State<Mainhome> createState() => _MainhomeState();
}

class _MainhomeState extends State<Mainhome> {

  Color myColor = const Color(0xFFF5F7FA);

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 42),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(subtitle, style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return  Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('কৃষি প্রযুক্তির সবকিছু একসাথে', style: TextStyle(
                color: myColor
              )),
              const SizedBox(height: 8),
              Text('একটি প্ল্যাটফর্ম: পরামর্শ, কেনাকাটা, শেখা আর ফসল পরিকল্পনা — সবই সহজে এবং ব্যবহারকারী বান্ধব।',style: TextStyle(
                color: myColor
              ),),
              const SizedBox(height: 20),

              // Feature Cards
              _buildFeatureCard(
                icon: Icons.local_hospital,
                title: 'Doctor — কৃষি বিশেষজ্ঞ',
                subtitle: 'ফসল রোগ নির্ণয়, পরামর্শ, এবং টেলিমেডিসিন সাপোর্ট।',
                onTap: () {},
              ),

              _buildFeatureCard(
                icon: Icons.shopping_cart,
                title: 'Ecomerge — ই-কমার্স',
                subtitle: 'বীজ, সার, ও কৃষি যন্ত্রপাতি কেনা-বেচার সহজ প্ল্যাটফর্ম।',
                onTap: () {},
              ),

              _buildFeatureCard(
                icon: Icons.video_library,
                title: 'Learning — শেখার প্ল্যাটফর্ম',
                subtitle: 'কৃষি টিউটোরিয়াল, ভিডিও কোর্স এবং প্রয়োগভিত্তিক কন্টেন্ট।',
                onTap: () {},
              ),

              _buildFeatureCard(
                icon: Icons.calendar_today,
                title: 'Cultivation Plan — চাষ পরিকল্পনা',
                subtitle: 'বীজ বাছাই থেকে কাটা পর্যন্ত কাস্টম ফসল পরিকল্পনা টুল।',
                onTap: () {},
              ),

              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 12),

              // Updates & Tips Section
              Text('নতুন টিপস ও আপডেট', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.fiber_new),
                title: const Text('সাম্প্রতিক: ধান-বীজ বপনের শ্রেষ্ঠ সময়'),
                subtitle: const Text('এপ্রিল-মে মাসে ড্রপ-ইরিগেশন ব্যবহার করলে ফলন বাড়ে।'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),

              const SizedBox(height: 6),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.star_border),
                title: const Text('প্রিয় টিউটোরিয়াল: মাটির পিএইচ ঠিক করুন',style: TextStyle(
                  color: Colors.white
                ),),
                subtitle: const Text('ভিডিও দেখুন — 10 মিনিটে মাটি টেস্ট করা শিখুন।',style: TextStyle(color: Colors.white),),
                trailing: const Icon(Icons.play_arrow),
                onTap: () {},
              ),

              const SizedBox(height: 40),
              Center(child: Text('আরও জানতে উপরের মেনু থেকে পছন্দ করুন', style: TextStyle(
                color: myColor
              ))),
            ],
    );
  }
}