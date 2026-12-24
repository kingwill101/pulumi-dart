// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PageRuleActionsCacheKeyFieldsCookie({
  final pulumi.Input<List<String>?>? checkPresences,
  final pulumi.Input<List<String>?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkPresences': ?checkPresences,
      'includes': ?includes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkPresences: pulumi.decodeOptionalInput(
        map['checkPresences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
