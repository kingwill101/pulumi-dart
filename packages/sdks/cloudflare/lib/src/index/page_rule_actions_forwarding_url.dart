// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PageRuleActionsForwardingUrl({
  required final pulumi.Input<int> statusCode,
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'statusCode': statusCode, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
