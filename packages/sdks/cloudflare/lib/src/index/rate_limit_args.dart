// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rate_limit_action.dart';
import 'rate_limit_match.dart';

/// {@template pulumi_index_rate_limit_rate_limit_args_doc}
/// The set of arguments for RateLimit.
/// {@endtemplate}
/// {@macro pulumi_index_rate_limit_rate_limit_args_doc}
class const RateLimitArgs({
  /// The action to perform when the threshold of matched traffic within the configured period is exceeded.
  required final pulumi.Input<RateLimitAction> action,

  /// Determines which traffic the rate limit counts towards the threshold.
  required final pulumi.Input<RateLimitMatch> match,

  /// The time in seconds (an integer value) to count matching traffic. If the count exceeds the configured threshold within this period, Cloudflare will perform the configured action.
  required final pulumi.Input<double> period,

  /// Defines the unique identifier of the rate limit.
  final pulumi.Input<String?>? rateLimitId,

  /// The threshold that will trigger the configured mitigation action. Configure this value along with the `period` property to establish a threshold per period.
  required final pulumi.Input<double> threshold,

  /// Defines an identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<RateLimitAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'match': pulumi.Input.mapInputValue<RateLimitMatch, Map<String, dynamic>>(
        match,
        (value) => value.toMap(),
      ),
      'period': period,
      'rateLimitId': ?rateLimitId,
      'threshold': threshold,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(map['action'], RateLimitAction.fromMap),
      match: pulumi.decodeObjectInput(map['match'], RateLimitMatch.fromMap),
      period: pulumi.decodeInput(map['period'], pulumi.decodeNumber),
      rateLimitId: pulumi.decodeOptionalInput(
        map['rateLimitId'],
        pulumi.decodeString,
      ),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
