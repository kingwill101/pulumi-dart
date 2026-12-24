// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPartition.
class const GetPartitionResult({
  /// Base DNS domain name for the current partition (e.g., `amazonaws.com` in AWS Commercial, `amazonaws.com.cn` in AWS China).
  final String? dnsSuffix,

  /// (**Deprecated**) Identifier of the current partition (e.g., `aws` in AWS Commercial, `aws-cn` in AWS China). Use `partition` instead.
  final String? id,

  /// Identifier of the current partition (e.g., `aws` in AWS Commercial, `aws-cn` in AWS China).
  final String? partition,

  /// Prefix of service names (e.g., `com.amazonaws` in AWS Commercial, `cn.com.amazonaws` in AWS China).
  final String? reverseDnsPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsSuffix': ?dnsSuffix,
      'id': ?id,
      'partition': ?partition,
      'reverseDnsPrefix': ?reverseDnsPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsSuffix: pulumi.decodeOptional(map['dnsSuffix'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      partition: pulumi.decodeOptional(map['partition'], pulumi.decodeString),
      reverseDnsPrefix: pulumi.decodeOptional(
        map['reverseDnsPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
