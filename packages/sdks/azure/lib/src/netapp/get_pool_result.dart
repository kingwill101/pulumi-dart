// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPool.
class const GetPoolResult({
  final String? accountName,

  /// Whether the NetApp Pool can hold cool access enabled volumes.
  final bool? coolAccessEnabled,

  /// The custom throughput for the pool in MiB/s.
  final int? customThroughputMibps,

  /// The encryption type of the pool.
  final String? encryptionType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the NetApp Pool exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The service level of the file system.
  final String? serviceLevel,

  /// Provisioned size of the pool in TB.
  final int? sizeInTb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'coolAccessEnabled': ?coolAccessEnabled,
      'customThroughputMibps': ?customThroughputMibps,
      'encryptionType': ?encryptionType,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'serviceLevel': ?serviceLevel,
      'sizeInTb': ?sizeInTb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      coolAccessEnabled: pulumi.decodeOptional(
        map['coolAccessEnabled'],
        pulumi.decodeBool,
      ),
      customThroughputMibps: pulumi.decodeOptional(
        map['customThroughputMibps'],
        pulumi.decodeInt,
      ),
      encryptionType: pulumi.decodeOptional(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceLevel: pulumi.decodeOptional(
        map['serviceLevel'],
        pulumi.decodeString,
      ),
      sizeInTb: pulumi.decodeOptional(map['sizeInTb'], pulumi.decodeInt),
    );
  }
}
