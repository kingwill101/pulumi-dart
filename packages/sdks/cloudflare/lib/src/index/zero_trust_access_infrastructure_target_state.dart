// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_infrastructure_target_ip.dart';

/// Input properties used for looking up and filtering ZeroTrustAccessInfrastructureTarget resources.
class const ZeroTrustAccessInfrastructureTargetState({
  /// Account identifier
  final pulumi.Input<String?>? accountId,

  /// Date and time at which the target was created
  final pulumi.Input<String?>? createdAt,

  /// A non-unique field that refers to a target. Case insensitive, maximum
  /// length of 255 characters, supports the use of special characters dash
  /// and period, does not support spaces, and must start and end with an
  /// alphanumeric character.
  final pulumi.Input<String?>? hostname,

  /// The IPv4/IPv6 address that identifies where to reach a target
  final pulumi.Input<ZeroTrustAccessInfrastructureTargetIp?>? ip,

  /// Date and time at which the target was modified
  final pulumi.Input<String?>? modifiedAt,

  /// Optional tags to associate with the target. Keys and values are
  /// user-defined strings.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'hostname': ?hostname,
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessInfrastructureTargetIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'modifiedAt': ?modifiedAt,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptionalObjectInput(
        map['ip'],
        ZeroTrustAccessInfrastructureTargetIp.fromMap,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
