// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_rate_limit_get_rate_limit_args_doc}
/// Arguments for getRateLimit.
/// {@endtemplate}
/// {@macro pulumi_index_get_rate_limit_get_rate_limit_args_doc}
class const GetRateLimitArgs({
  /// Defines the unique identifier of the rate limit.
  required final pulumi.Input<String> rateLimitId,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rateLimitId': rateLimitId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rateLimitId: pulumi.decodeInput(map['rateLimitId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
