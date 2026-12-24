// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_response.dart';

/// The properties related to a storage container endpoint.
class const RoutingStorageContainerPropertiesResponse({
  /// Method used to authenticate against the storage endpoint
  final pulumi.Input<String?>? authenticationType,

  /// Time interval at which blobs are written to storage. Value should be between 60 and 720 seconds. Default value is 300 seconds.
  final pulumi.Input<int?>? batchFrequencyInSeconds,

  /// The connection string of the storage account.
  final pulumi.Input<String?>? connectionString,

  /// The name of storage container in the storage account.
  required final pulumi.Input<String> containerName,

  /// Encoding that is used to serialize messages to blobs. Supported values are 'avro', 'avrodeflate', and 'JSON'. Default value is 'avro'.
  final pulumi.Input<String?>? encoding,

  /// The url of the storage endpoint. It must include the protocol https://
  final pulumi.Input<String?>? endpointUri,

  /// File name format for the blob. Default format is {iothub}/{partition}/{YYYY}/{MM}/{DD}/{HH}/{mm}. All parameters are mandatory but can be reordered.
  final pulumi.Input<String?>? fileNameFormat,

  /// Id of the storage container endpoint
  final pulumi.Input<String?>? id,

  /// Managed identity properties of routing storage endpoint.
  final pulumi.Input<ManagedIdentityResponse?>? identity,

  /// Maximum number of bytes for each blob written to storage. Value should be between 10485760(10MB) and 524288000(500MB). Default value is 314572800(300MB).
  final pulumi.Input<int?>? maxChunkSizeInBytes,

  /// The name that identifies this endpoint. The name can only include alphanumeric characters, periods, underscores, hyphens and has a maximum length of 64 characters. The following names are reserved:  events, fileNotifications, $default. Endpoint names must be unique across endpoint types.
  required final pulumi.Input<String> name,

  /// The name of the resource group of the storage account.
  final pulumi.Input<String?>? resourceGroup,

  /// The subscription identifier of the storage account.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'batchFrequencyInSeconds': ?batchFrequencyInSeconds,
      'connectionString': ?connectionString,
      'containerName': containerName,
      'encoding': ?encoding,
      'endpointUri': ?endpointUri,
      'fileNameFormat': ?fileNameFormat,
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'maxChunkSizeInBytes': ?maxChunkSizeInBytes,
      'name': name,
      'resourceGroup': ?resourceGroup,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      batchFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['batchFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      fileNameFormat: pulumi.decodeOptionalInput(
        map['fileNameFormat'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedIdentityResponse.fromMap,
      ),
      maxChunkSizeInBytes: pulumi.decodeOptionalInput(
        map['maxChunkSizeInBytes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
