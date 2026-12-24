// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The abuse penalty.
class const AbusePenaltyResponse({
  /// The action of AbusePenalty.
  final pulumi.Input<String?>? action,

  /// The datetime of expiration of the AbusePenalty.
  final pulumi.Input<String?>? expiration,

  /// The percentage of rate limit.
  final pulumi.Input<double?>? rateLimitPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'expiration': ?expiration,
      'rateLimitPercentage': ?rateLimitPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      rateLimitPercentage: pulumi.decodeOptionalInput(
        map['rateLimitPercentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
