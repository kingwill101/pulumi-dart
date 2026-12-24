// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayPolicyExpiration({
  /// Defines the default duration a policy active in minutes. Must set in order to use the `resetExpiration` endpoint on this rule.
  final pulumi.Input<int?>? duration,

  /// Indicates whether the policy is expired.
  final pulumi.Input<bool?>? expired,

  /// Show the timestamp when the policy expires and stops applying. The value must follow RFC 3339 and include a UTC offset. The system accepts non-zero offsets but converts them to the equivalent UTC+00:00 value and returns timestamps with a trailing Z. Expiration policies ignore client timezones and expire globally at the specified expiresAt time.
  required final pulumi.Input<String> expiresAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'expired': ?expired,
      'expiresAt': expiresAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(map['duration'], pulumi.decodeInt),
      expired: pulumi.decodeOptionalInput(map['expired'], pulumi.decodeBool),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
    );
  }
}
