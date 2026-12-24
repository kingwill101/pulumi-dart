// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SetCommonInstanceMetadataOperationMetadataResponseDeploymentmanagerV2beta({
  /// The client operation id.
  required final pulumi.Input<String> clientOperationId,

  /// Status information per location (location name is key). Example key: zones/us-central1-a
  required final pulumi.Input<Map<String, String>> perLocationOperations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientOperationId': clientOperationId,
      'perLocationOperations': perLocationOperations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientOperationId: pulumi.decodeInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      perLocationOperations: pulumi.decodeInput(
        map['perLocationOperations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
