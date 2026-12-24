// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of RuleOption
class const RuleOptionResponse({
  /// Property keyword
  final pulumi.Input<String?>? keyword,

  /// Property settings
  final pulumi.Input<List<String>?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyword': ?keyword, 'settings': ?settings};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyword: pulumi.decodeOptionalInput(map['keyword'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
