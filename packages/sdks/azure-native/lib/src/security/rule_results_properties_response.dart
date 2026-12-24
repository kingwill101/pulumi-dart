// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule results properties.
class const RuleResultsPropertiesResponse({
  /// Expected results in the baseline.
  final pulumi.Input<List<List<String>>?>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'results': ?results};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      results: pulumi.decodeOptionalInput(
        map['results'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
