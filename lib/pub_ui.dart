import 'package:flutter/material.dart';
import 'home_ui.dart';

class PubUI extends StatelessWidget {
  const PubUI({super.key});
  @override
  Widget build(BuildContext context) => const HotlineList(title: 'สายด่วน\nสาธารณูปโภค', subtitle: 'เบอร์ติดต่อสาธารณูปโภคและเครือข่ายมือถือ', assetFolder: 'assets/images/pubutil', imagePrefix: 'pub', entries: [
    HotlineEntry('การไฟฟ้านครหลวง', '1130'), HotlineEntry('การไฟฟ้าส่วนภูมิภาค', '1129'), HotlineEntry('การไฟฟ้าฝ่ายผลิต', '1416'), HotlineEntry('การประปานครหลวง', '1125'), HotlineEntry('การประปาส่วนภูมิภาค', '1662'), HotlineEntry('True', '1242'), HotlineEntry('dtac', '1678'), HotlineEntry('AIS', '1175'), HotlineEntry('โทรคมนาคมแห่งชาติ (NT)', '1100'),
  ]);
}
