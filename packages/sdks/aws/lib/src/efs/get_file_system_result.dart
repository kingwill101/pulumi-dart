// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_file_system_lifecycle_policy.dart';
import 'get_file_system_protection.dart';

/// Result data returned by getFileSystem.
class const GetFileSystemResult({
  /// ARN of the file system.
  final String? arn,

  /// The identifier of the Availability Zone in which the file system's One Zone storage classes exist.
  final String? availabilityZoneId,

  /// The Availability Zone name in which the file system's One Zone storage classes exist.
  final String? availabilityZoneName,
  final String? creationToken,

  /// DNS name for the filesystem per [documented convention](http://docs.aws.amazon.com/efs/latest/ug/mounting-fs-mount-cmd-dns-name.html).
  final String? dnsName,

  /// Whether EFS is encrypted.
  final bool? encrypted,
  final String? fileSystemId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN for the KMS encryption key.
  final String? kmsKeyId,

  /// File system [lifecycle policy](https://docs.aws.amazon.com/efs/latest/ug/API_LifecyclePolicy.html) object.
  final List<GetFileSystemLifecyclePolicy>? lifecyclePolicies,

  /// The value of the file system's `Name` tag.
  final String? name,

  /// File system performance mode.
  final String? performanceMode,
  final List<GetFileSystemProtection>? protections,

  /// The throughput, measured in MiB/s, that you want to provision for the file system.
  final double? provisionedThroughputInMibps,
  final String? region,

  /// Current byte count used by the file system.
  final int? sizeInBytes,

  /// A map of tags to assign to the file system.
  final Map<String, String>? tags,

  /// Throughput mode for the file system.
  final String? throughputMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZoneId': ?availabilityZoneId,
      'availabilityZoneName': ?availabilityZoneName,
      'creationToken': ?creationToken,
      'dnsName': ?dnsName,
      'encrypted': ?encrypted,
      'fileSystemId': ?fileSystemId,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'lifecyclePolicies': ?switch (lifecyclePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFileSystemLifecyclePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'performanceMode': ?performanceMode,
      'protections': ?switch (protections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFileSystemProtection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisionedThroughputInMibps': ?provisionedThroughputInMibps,
      'region': ?region,
      'sizeInBytes': ?sizeInBytes,
      'tags': ?tags,
      'throughputMode': ?throughputMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availabilityZoneName: pulumi.decodeOptional(
        map['availabilityZoneName'],
        pulumi.decodeString,
      ),
      creationToken: pulumi.decodeOptional(
        map['creationToken'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      encrypted: pulumi.decodeOptional(map['encrypted'], pulumi.decodeBool),
      fileSystemId: pulumi.decodeOptional(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      lifecyclePolicies: pulumi.decodeOptional(
        map['lifecyclePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFileSystemLifecyclePolicy.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      performanceMode: pulumi.decodeOptional(
        map['performanceMode'],
        pulumi.decodeString,
      ),
      protections: pulumi.decodeOptional(
        map['protections'],
        (value) =>
            pulumi.decodeObjectList(value, GetFileSystemProtection.fromMap),
      ),
      provisionedThroughputInMibps: pulumi.decodeOptional(
        map['provisionedThroughputInMibps'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sizeInBytes: pulumi.decodeOptional(map['sizeInBytes'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputMode: pulumi.decodeOptional(
        map['throughputMode'],
        pulumi.decodeString,
      ),
    );
  }
}
