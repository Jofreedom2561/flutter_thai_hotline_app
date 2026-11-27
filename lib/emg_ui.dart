import 'package:flutter/material.dart';
import 'home_ui.dart';

class EmgUI extends StatelessWidget {
  const EmgUI({super.key});
  @override
  Widget build(BuildContext context) => const HotlineList(title: 'สายด่วน\nอุบัติเหตุ-เหตุฉุกเฉิน', subtitle: 'แจ้งอุบัติเหตุและเหตุฉุกเฉิน', assetFolder: 'assets/images/emergency', imagePrefix: 'emg', entries: [
    HotlineEntry('เหตุด่วนเหตุร้าย', '191'), HotlineEntry('แจ้งไฟไหม้ สัตว์เข้าบ้าน', '199'), HotlineEntry('สายด่วนรถหาย (ตำรวจแห่งชาติ)', '1192'), HotlineEntry('อุบัติเหตุทางน้ำ', '1196'), HotlineEntry('แจ้งคนหาย', '1300'), HotlineEntry('ศูนย์ปลอดภัยคมนาคม', '1356'), HotlineEntry('หน่วยแพทย์กู้ชีพ', '1554'), HotlineEntry('ศูนย์เอราวัณ', '1646'), HotlineEntry('เจ็บป่วยฉุกเฉิน', '1669'),
  ]);
}
