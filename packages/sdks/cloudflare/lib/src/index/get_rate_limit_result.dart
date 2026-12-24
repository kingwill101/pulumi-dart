// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_rate_limit_action.dart';
import 'get_rate_limit_bypass.dart';
import 'get_rate_limit_match.dart';

/// Result data returned by getRateLimit.
class const GetRateLimitResult({
  /// The action to perform when the threshold of matched traffic within the configured period is exceeded.
  final GetRateLimitAction? action,

  /// Criteria specifying when the current rate limit should be bypassed. You can specify that the rate limit should not apply to one or more URLs.
  final List<GetRateLimitBypass>? bypasses,

  /// An informative summary of the rule. This value is sanitized and any tags will be removed.
  final String? description,

  /// When true, indicates that the rate limit is currently disabled.
  final bool? disabled,

  /// Defines the unique identifier of the rate limit.
  final String? id,

  /// Determines which traffic the rate limit counts towards the threshold.
  final GetRateLimitMatch? match,

  /// The time in seconds (an integer value) to count matching traffic. If the count exceeds the configured threshold within this period, Cloudflare will perform the configured action.
  final double? period,

  /// Defines the unique identifier of the rate limit.
  final String? rateLimitId,

  /// The threshold that will trigger the configured mitigation action. Configure this value along with the `period` property to establish a threshold per period.
  final double? threshold,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action?.toMap(),
      'bypasses': ?switch (bypasses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRateLimitBypass, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'description': ?description,
      'disabled': ?disabled,
      'id': ?id,
      'match': ?match?.toMap(),
      'period': ?period,
      'rateLimitId': ?rateLimitId,
      'threshold': ?threshold,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeNullableObject(
        map['action'],
        GetRateLimitAction.fromMap,
      ),
      bypasses: pulumi.decodeOptional(
        map['bypasses'],
        (value) => pulumi.decodeObjectList(value, GetRateLimitBypass.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      match: pulumi.decodeNullableObject(
        map['match'],
        GetRateLimitMatch.fromMap,
      ),
      period: pulumi.decodeOptional(map['period'], pulumi.decodeNumber),
      rateLimitId: pulumi.decodeOptional(
        map['rateLimitId'],
        pulumi.decodeString,
      ),
      threshold: pulumi.decodeOptional(map['threshold'], pulumi.decodeNumber),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
