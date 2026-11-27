import 'package:flutter/material.dart';
import 'home_ui.dart';

class BankUI extends StatelessWidget {
  const BankUI({super.key});
  @override
  Widget build(BuildContext context) => const HotlineList(title: 'สายด่วน\nธนาคาร', subtitle: 'เบอร์ติดต่อธนาคาร', assetFolder: 'assets/images/bank', imagePrefix: 'bank', entries: [
    HotlineEntry('ธนาคารกรุงเทพ', '1333'), HotlineEntry('ธนาคารออมสิน', '1115'), HotlineEntry('ธนาคารกสิกรไทย', '02-888-8888'), HotlineEntry('ธนาคารกรุงไทย', '02-111-1111'), HotlineEntry('ธนาคารกรุงศรีอยุธยา', '1572'), HotlineEntry('ธนาคารทหารไทยธนชาต', '1428'), HotlineEntry('ธนาคารซิตี้แบงก์', '1588'), HotlineEntry('ธนาคารอาคารสงเคราะห์', '02-645-9000'), HotlineEntry('ไทยพาณิชย์', '02-777-7777'), HotlineEntry('ธนาคารเกียรตินาคินภัทร', '02-165-5555'), HotlineEntry('ธนาคารไทยเครดิต', '02-697-5454'), HotlineEntry('ธนาคารยูโอบี', '02-285-1555'), HotlineEntry('ธนาคารทิสโก้', '02-633-6000'),
  ]);
}
