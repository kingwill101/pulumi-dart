// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Spark configuration reference.
class const SparkConfigurationParametrizationReferenceResponse({
  /// Reference spark configuration name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> referenceName,

  /// Spark configuration reference type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceName': referenceName, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceName: pulumi.decodeInput(map['referenceName'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
