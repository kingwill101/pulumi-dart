// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PageRuleActionsCacheKeyFieldsQueryString({
  final pulumi.Input<List<String>?>? excludes,
  final pulumi.Input<List<String>?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'excludes': ?excludes, 'includes': ?includes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
