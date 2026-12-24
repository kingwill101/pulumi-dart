// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides information about the relationship properties.
class const RelationshipMetadataResponse({
  /// The type of the relationship source resource.
  required final pulumi.Input<String> sourceType,

  /// The type of the relationship target resource.
  required final pulumi.Input<String> targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceType': sourceType,
      'targetType': targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
    );
  }
}
