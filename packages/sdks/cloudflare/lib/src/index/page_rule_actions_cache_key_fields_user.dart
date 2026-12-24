// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PageRuleActionsCacheKeyFieldsUser({
  final pulumi.Input<bool?>? deviceType,
  final pulumi.Input<bool?>? geo,
  final pulumi.Input<bool?>? lang,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceType': ?deviceType,
      'geo': ?geo,
      'lang': ?lang,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceType: pulumi.decodeOptionalInput(
        map['deviceType'],
        pulumi.decodeBool,
      ),
      geo: pulumi.decodeOptionalInput(map['geo'], pulumi.decodeBool),
      lang: pulumi.decodeOptionalInput(map['lang'], pulumi.decodeBool),
    );
  }
}
