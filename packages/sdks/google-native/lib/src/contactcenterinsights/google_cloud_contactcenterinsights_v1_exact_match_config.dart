// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Exact match configuration.
class const GoogleCloudContactcenterinsightsV1ExactMatchConfig({
  /// Whether to consider case sensitivity when performing an exact match.
  final pulumi.Input<bool?>? caseSensitive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caseSensitive': ?caseSensitive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
    );
  }
}
