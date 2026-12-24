// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingestion policy properties.
class const IngestionSourcesPropertiesFormatResponse({
  /// Resource ID.
  final pulumi.Input<String?>? resourceId,

  /// Ingestion source type.
  final pulumi.Input<String?>? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceId': ?resourceId,
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
