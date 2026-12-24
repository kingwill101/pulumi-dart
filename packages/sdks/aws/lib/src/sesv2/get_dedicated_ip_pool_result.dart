// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_ip_pool_dedicated_ip.dart';

/// Result data returned by getDedicatedIpPool.
class const GetDedicatedIpPoolResult({
  /// ARN of the Dedicated IP Pool.
  final String? arn,

  /// List of objects describing the pool's dedicated IP's. See `dedicatedIps`.
  final List<GetDedicatedIpPoolDedicatedIp>? dedicatedIps,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? poolName,
  final String? region,

  /// IP pool scaling mode. Valid values: `STANDARD`, `MANAGED`.
  final String? scalingMode,

  /// Map of tags attached to the pool.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dedicatedIps': ?switch (dedicatedIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedIpPoolDedicatedIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'poolName': ?poolName,
      'region': ?region,
      'scalingMode': ?scalingMode,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      dedicatedIps: pulumi.decodeOptional(
        map['dedicatedIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedIpPoolDedicatedIp.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      poolName: pulumi.decodeOptional(map['poolName'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      scalingMode: pulumi.decodeOptional(
        map['scalingMode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
