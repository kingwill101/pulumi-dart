// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of single instance of redis.
class const RedisInstanceDetailsResponse({
  /// Specifies whether the instance is a primary node.
  required final pulumi.Input<bool> isMaster,

  /// Specifies whether the instance is a primary node.
  required final pulumi.Input<bool> isPrimary,

  /// If enableNonSslPort is true, provides Redis instance Non-SSL port.
  required final pulumi.Input<int> nonSslPort,

  /// If clustering is enabled, the Shard ID of Redis Instance
  required final pulumi.Input<int> shardId,

  /// Redis instance SSL port.
  required final pulumi.Input<int> sslPort,

  /// If the Cache uses availability zones, specifies availability zone where this instance is located.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isMaster': isMaster,
      'isPrimary': isPrimary,
      'nonSslPort': nonSslPort,
      'shardId': shardId,
      'sslPort': sslPort,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isMaster: pulumi.decodeInput(map['isMaster'], pulumi.decodeBool),
      isPrimary: pulumi.decodeInput(map['isPrimary'], pulumi.decodeBool),
      nonSslPort: pulumi.decodeInput(map['nonSslPort'], pulumi.decodeInt),
      shardId: pulumi.decodeInput(map['shardId'], pulumi.decodeInt),
      sslPort: pulumi.decodeInput(map['sslPort'], pulumi.decodeInt),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
