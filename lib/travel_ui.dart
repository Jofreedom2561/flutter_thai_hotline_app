import 'package:flutter/material.dart';
import 'home_ui.dart';

class TravelUI extends StatelessWidget {
  const TravelUI({super.key});
  @override
  Widget build(BuildContext context) => const HotlineList(title: 'สายด่วน\nการเดินทาง', subtitle: 'สอบถามข้อมูลการเดินทาง', assetFolder: 'assets/images/travel', imagePrefix: 'travel', entries: [
    HotlineEntry('กรมทางหลวงชนบท', '1146'), HotlineEntry('ตำรวจท่องเที่ยว', '1155'), HotlineEntry('ตำรวจทางหลวง', '1193'), HotlineEntry('ข้อมูลจราจร', '1197'), HotlineEntry('ขสมก.', '1348'), HotlineEntry('บขส.', '1490'), HotlineEntry('เส้นทางบนทางด่วน', '1543'), HotlineEntry('กรมทางหลวง', '1586'), HotlineEntry('การรถไฟแห่งประเทศไทย', '1690'),
  ]);
}
