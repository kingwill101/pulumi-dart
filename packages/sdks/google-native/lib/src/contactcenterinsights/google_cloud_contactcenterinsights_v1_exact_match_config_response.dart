// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Exact match configuration.
class const GoogleCloudContactcenterinsightsV1ExactMatchConfigResponse({
  /// Whether to consider case sensitivity when performing an exact match.
  required final pulumi.Input<bool> caseSensitive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caseSensitive': caseSensitive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
    );
  }
}
