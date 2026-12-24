// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the storage blob based dead letter destination.
class const StorageBlobDeadLetterDestinationResponse({
  /// The name of the Storage blob container that is the destination of the deadletter events
  final pulumi.Input<String?>? blobContainerName,

  /// Type of the endpoint for the dead letter destination
  /// Expected value is 'StorageBlob'.
  required final pulumi.Input<String> endpointType,

  /// The Azure Resource ID of the storage account that is the destination of the deadletter events
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerName': ?blobContainerName,
      'endpointType': endpointType,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerName: pulumi.decodeOptionalInput(
        map['blobContainerName'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
