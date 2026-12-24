// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_infrastructure_target_ip.dart';

/// {@template pulumi_index_zero_trust_access_infrastructure_target_zero_trust_access_infrastructure_target_args_doc}
/// The set of arguments for ZeroTrustAccessInfrastructureTarget.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_infrastructure_target_zero_trust_access_infrastructure_target_args_doc}
class const ZeroTrustAccessInfrastructureTargetArgs({
  /// Account identifier
  required final pulumi.Input<String> accountId,

  /// A non-unique field that refers to a target. Case insensitive, maximum
  /// length of 255 characters, supports the use of special characters dash
  /// and period, does not support spaces, and must start and end with an
  /// alphanumeric character.
  required final pulumi.Input<String> hostname,

  /// The IPv4/IPv6 address that identifies where to reach a target
  required final pulumi.Input<ZeroTrustAccessInfrastructureTargetIp> ip,

  /// Optional tags to associate with the target. Keys and values are
  /// user-defined strings.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'hostname': hostname,
      'ip':
          pulumi.Input.mapInputValue<
            ZeroTrustAccessInfrastructureTargetIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ip: pulumi.decodeObjectInput(
        map['ip'],
        ZeroTrustAccessInfrastructureTargetIp.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
