// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capture_identity_response.dart';

/// Capture storage details for capture description
class const DestinationResponse({
  /// Blob naming convention for archive, e.g. {Namespace}/{EventHub}/{PartitionId}/{Year}/{Month}/{Day}/{Hour}/{Minute}/{Second}. Here all the parameters (Namespace,EventHub .. etc) are mandatory irrespective of order
  final pulumi.Input<String?>? archiveNameFormat,

  /// Blob container Name
  final pulumi.Input<String?>? blobContainer,

  /// The Azure Data Lake Store name for the captured events
  final pulumi.Input<String?>? dataLakeAccountName,

  /// The destination folder path for the captured events
  final pulumi.Input<String?>? dataLakeFolderPath,

  /// Subscription Id of Azure Data Lake Store
  final pulumi.Input<String?>? dataLakeSubscriptionId,

  /// A value that indicates whether capture description is enabled.
  final pulumi.Input<CaptureIdentityResponse?>? identity,

  /// Name for capture destination
  final pulumi.Input<String?>? name,

  /// Resource id of the storage account to be used to create the blobs
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveNameFormat': ?archiveNameFormat,
      'blobContainer': ?blobContainer,
      'dataLakeAccountName': ?dataLakeAccountName,
      'dataLakeFolderPath': ?dataLakeFolderPath,
      'dataLakeSubscriptionId': ?dataLakeSubscriptionId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            CaptureIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': ?name,
      'storageAccountResourceId': ?storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveNameFormat: pulumi.decodeOptionalInput(
        map['archiveNameFormat'],
        pulumi.decodeString,
      ),
      blobContainer: pulumi.decodeOptionalInput(
        map['blobContainer'],
        pulumi.decodeString,
      ),
      dataLakeAccountName: pulumi.decodeOptionalInput(
        map['dataLakeAccountName'],
        pulumi.decodeString,
      ),
      dataLakeFolderPath: pulumi.decodeOptionalInput(
        map['dataLakeFolderPath'],
        pulumi.decodeString,
      ),
      dataLakeSubscriptionId: pulumi.decodeOptionalInput(
        map['dataLakeSubscriptionId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        CaptureIdentityResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
