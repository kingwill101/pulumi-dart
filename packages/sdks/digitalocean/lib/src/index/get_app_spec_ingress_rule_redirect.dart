// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecIngressRuleRedirect({
  final pulumi.Input<String?>? authority,
  final pulumi.Input<int?>? port,
  final pulumi.Input<int?>? redirectCode,
  final pulumi.Input<String?>? scheme,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority': ?authority,
      'port': ?port,
      'redirectCode': ?redirectCode,
      'scheme': ?scheme,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      redirectCode: pulumi.decodeOptionalInput(
        map['redirectCode'],
        pulumi.decodeInt,
      ),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
