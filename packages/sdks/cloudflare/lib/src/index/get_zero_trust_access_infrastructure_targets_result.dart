// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_infrastructure_targets_result_ip.dart';

class const GetZeroTrustAccessInfrastructureTargetsResult({
  /// Date and time at which the target was created
  required final pulumi.Input<String> createdAt,

  /// A non-unique field that refers to a target
  required final pulumi.Input<String> hostname,

  /// Target identifier
  required final pulumi.Input<String> id,

  /// The IPv4/IPv6 address that identifies where to reach a target
  required final pulumi.Input<GetZeroTrustAccessInfrastructureTargetsResultIp>
  ip,

  /// Date and time at which the target was modified
  required final pulumi.Input<String> modifiedAt,

  /// Tags assigned to the target. Empty when no tags are assigned.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'hostname': hostname,
      'id': id,
      'ip':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessInfrastructureTargetsResultIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'modifiedAt': modifiedAt,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        GetZeroTrustAccessInfrastructureTargetsResultIp.fromMap,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
