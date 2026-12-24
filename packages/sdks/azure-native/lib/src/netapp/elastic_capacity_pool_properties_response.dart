// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_encryption_configuration_response.dart';

/// Elastic capacity pool properties
class const ElasticCapacityPoolPropertiesResponse({
  /// The Azure Resource URI for an Active Directory configuration. This is used by all the SMB volumes within the pool
  final pulumi.Input<String?>? activeDirectoryConfigResourceId,

  /// Current availability status of the resource.
  required final pulumi.Input<String> availabilityStatus,

  /// Indicates the current zone of the pool. This can be changed for zoneRedundant service level pool with the changeZone action
  required final pulumi.Input<String> currentZone,

  /// Encryption settings
  final pulumi.Input<ElasticEncryptionConfigurationResponse?>? encryption,

  /// Azure lifecycle management.
  required final pulumi.Input<String> provisioningState,

  /// The service level of the elastic capacity pool
  required final pulumi.Input<String> serviceLevel,

  /// Provisioned size of the pool (in bytes). For zoneRedundant service level pool, value must be in the range 1TiB to 16TiB or 1TiB to 128TiB for supported region. Values expressed in bytes as multiples of 1TiB till 16TiB and in multiples of 8TiB from 24TiB to 128TiB. Pool size can't be shrunk once it is created.
  required final pulumi.Input<double> size,

  /// The Azure Resource URI for a delegated subnet. Must have the delegation Microsoft.NetApp/elasticVolumes, this is used by all the volumes within the pool
  required final pulumi.Input<String> subnetResourceId,

  /// Total throughput of the pool in MiB/s
  required final pulumi.Input<double> totalThroughputMibps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConfigResourceId': ?activeDirectoryConfigResourceId,
      'availabilityStatus': availabilityStatus,
      'currentZone': currentZone,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticEncryptionConfigurationResponse,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'serviceLevel': serviceLevel,
      'size': size,
      'subnetResourceId': subnetResourceId,
      'totalThroughputMibps': totalThroughputMibps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConfigResourceId: pulumi.decodeOptionalInput(
        map['activeDirectoryConfigResourceId'],
        pulumi.decodeString,
      ),
      availabilityStatus: pulumi.decodeInput(
        map['availabilityStatus'],
        pulumi.decodeString,
      ),
      currentZone: pulumi.decodeInput(map['currentZone'], pulumi.decodeString),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        ElasticEncryptionConfigurationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceLevel: pulumi.decodeInput(
        map['serviceLevel'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      subnetResourceId: pulumi.decodeInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
      totalThroughputMibps: pulumi.decodeInput(
        map['totalThroughputMibps'],
        pulumi.decodeNumber,
      ),
    );
  }
}
