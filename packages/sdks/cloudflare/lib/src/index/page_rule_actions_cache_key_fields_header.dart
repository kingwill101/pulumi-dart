// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PageRuleActionsCacheKeyFieldsHeader({
  final pulumi.Input<List<String>?>? checkPresences,
  final pulumi.Input<List<String>?>? excludes,
  final pulumi.Input<List<String>?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkPresences': ?checkPresences,
      'excludes': ?excludes,
      'includes': ?includes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkPresences: pulumi.decodeOptionalInput(
        map['checkPresences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
