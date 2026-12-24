// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstancesResultSourceParamsWebCrawlerParseOptionsContentSelector({
  required final pulumi.Input<String> path,
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'selector': selector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}
