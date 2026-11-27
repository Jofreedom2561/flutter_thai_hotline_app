import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'travel_ui.dart';
import 'emg_ui.dart';
import 'bank_ui.dart';
import 'pub_ui.dart';
import 'about_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});
  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  int selected = 0;
  final pages = const [TravelUI(), EmgUI(), BankUI(), PubUI()];
  final labels = const ['การเดินทาง', 'อุบัติเหตุ-เหตุฉุกเฉิน', 'ธนาคาร', 'สาธารณูปโภค'];
  final icons = const [Icons.directions_car_outlined, Icons.emergency_outlined, Icons.account_balance_outlined, Icons.electrical_services_outlined];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('สายด่วน THAILAND', style: TextStyle(fontWeight: FontWeight.w600)),
          actions: [IconButton(tooltip: 'เกี่ยวกับแอป', icon: const Icon(Icons.info_outline), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutUI())))],
        ),
        body: IndexedStack(index: selected, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected,
          onDestinationSelected: (i) => setState(() => selected = i),
          destinations: List.generate(4, (i) => NavigationDestination(
            icon: Icon(icons[i]), selectedIcon: Icon(icons[i]), label: labels[i],
          )),
        ),
      );
}

class HotlineEntry {
  const HotlineEntry(this.name, this.number);
  final String name;
  final String number;
}

class HotlineList extends StatelessWidget {
  const HotlineList({super.key, required this.title, required this.subtitle, required this.assetFolder, required this.entries, required this.imagePrefix});
  final String title, subtitle, assetFolder, imagePrefix;
  final List<HotlineEntry> entries;

  @override
  Widget build(BuildContext context) => CustomScrollView(slivers: [
    SliverToBoxAdapter(child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      child: Column(children: [
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w600, height: 1.2)),
        const SizedBox(height: 14),
        ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.asset('$assetFolder/${imagePrefix}_0.png', height: 150, width: double.infinity, fit: BoxFit.contain, errorBuilder: (_, __, ___) => const SizedBox(height: 110))),
        const SizedBox(height: 6), Align(alignment: Alignment.centerLeft, child: Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 13))),
      ]),
    )),
    SliverPadding(padding: const EdgeInsets.fromLTRB(14, 4, 14, 22), sliver: SliverList.builder(
      itemCount: entries.length,
      itemBuilder: (context, i) => Card(
        color: Colors.white, elevation: 1, margin: const EdgeInsets.symmetric(vertical: 5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
          leading: Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Image.asset(
              '$assetFolder/${imagePrefix}_${i + 1}.png',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Icon(_iconFor(i), size: 23),
            ),
          ),
          title: Text(entries[i].name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          subtitle: Text(entries[i].number, style: const TextStyle(fontSize: 13)),
          trailing: IconButton(icon: const Icon(Icons.phone_outlined, size: 20), onPressed: () => showDialog<void>(context: context, builder: (context) => AlertDialog(
            title: const Text('โทรสายด่วน'), content: Text('โทร ${entries[i].name} เบอร์ ${entries[i].number}?'),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ปิด')), FilledButton(onPressed: () async {
              final number = entries[i].number.replaceAll('-', '');
              final uri = Uri(scheme: 'tel', path: number);
              await launchUrl(uri);
              if (context.mounted) Navigator.pop(context);
            }, child: const Text('โทร'))],
          ))),
        ),
      ),
    )),
  ]);

  IconData _iconFor(int index) => [Icons.directions_car_outlined, Icons.local_police_outlined, Icons.tour_outlined, Icons.route_outlined][index % 4];
}
