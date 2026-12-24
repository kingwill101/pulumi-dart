// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_encryption_configuration.dart';

/// Elastic capacity pool properties
class const ElasticCapacityPoolProperties({
  /// The Azure Resource URI for an Active Directory configuration. This is used by all the SMB volumes within the pool
  final pulumi.Input<String?>? activeDirectoryConfigResourceId,

  /// Encryption settings
  final pulumi.Input<ElasticEncryptionConfiguration?>? encryption,

  /// The service level of the elastic capacity pool
  required final pulumi.Input<dynamic> serviceLevel,

  /// Provisioned size of the pool (in bytes). For zoneRedundant service level pool, value must be in the range 1TiB to 16TiB or 1TiB to 128TiB for supported region. Values expressed in bytes as multiples of 1TiB till 16TiB and in multiples of 8TiB from 24TiB to 128TiB. Pool size can't be shrunk once it is created.
  required final pulumi.Input<double> size,

  /// The Azure Resource URI for a delegated subnet. Must have the delegation Microsoft.NetApp/elasticVolumes, this is used by all the volumes within the pool
  required final pulumi.Input<String> subnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConfigResourceId': ?activeDirectoryConfigResourceId,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticEncryptionConfiguration,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'serviceLevel': serviceLevel,
      'size': size,
      'subnetResourceId': subnetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConfigResourceId: pulumi.decodeOptionalInput(
        map['activeDirectoryConfigResourceId'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        ElasticEncryptionConfiguration.fromMap,
      ),
      serviceLevel: pulumi.decodeInput(map['serviceLevel'], (value) => value),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      subnetResourceId: pulumi.decodeInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
