// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ByoipPrefix resources.
class const ByoipPrefixState({
  /// A boolean indicating whether the prefix should be advertised.
  /// Defaults to `false`.
  final pulumi.Input<bool?>? advertised,

  /// The reason for failure if the status is "failed".
  final pulumi.Input<String?>? failureReason,

  /// The CIDR notation of the prefix (e.g., "192.0.2.0/24").
  final pulumi.Input<String?>? prefix,

  /// The DigitalOcean region where the prefix will be deployed.
  final pulumi.Input<String?>? region,

  /// The cryptographic signature proving ownership of the prefix.
  /// This is required during creation but can be omitted in subsequent updates.
  final pulumi.Input<String?>? signature,

  /// The current status of the BYOIP prefix (e.g., "verified", "pending", "failed").
  final pulumi.Input<String?>? status,

  /// The UUID of the BYOIP prefix.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertised': ?advertised,
      'failureReason': ?failureReason,
      'prefix': ?prefix,
      'region': ?region,
      'signature': ?signature,
      'status': ?status,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertised: pulumi.decodeOptionalInput(
        map['advertised'],
        pulumi.decodeBool,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
