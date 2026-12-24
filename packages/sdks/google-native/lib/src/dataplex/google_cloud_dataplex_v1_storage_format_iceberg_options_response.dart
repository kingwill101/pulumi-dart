// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes Iceberg data format.
class const GoogleCloudDataplexV1StorageFormatIcebergOptionsResponse({
  /// Optional. The location of where the iceberg metadata is present, must be within the table path
  required final pulumi.Input<String> metadataLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metadataLocation': metadataLocation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataLocation: pulumi.decodeInput(
        map['metadataLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
