// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancesBulkInsertOperationMetadataResponseDeploymentmanagerV2beta({
  /// Status information per location (location name is key). Example key: zones/us-central1-a
  required final pulumi.Input<Map<String, String>> perLocationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'perLocationStatus': perLocationStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      perLocationStatus: pulumi.decodeInput(
        map['perLocationStatus'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
