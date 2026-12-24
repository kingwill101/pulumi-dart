// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleRatelimit({
  /// Characteristics of the request on which the rate limit counter will be incremented.
  required final pulumi.Input<List<String>> characteristics,

  /// An expression that defines when the rate limit counter should be incremented. It defaults to the same as the rule's expression.
  required final pulumi.Input<String> countingExpression,

  /// Period of time in seconds after which the action will be disabled following its first execution.
  required final pulumi.Input<int> mitigationTimeout,

  /// Period in seconds over which the counter is being incremented.
  required final pulumi.Input<int> period,

  /// The threshold of requests per period after which the action will be executed for the first time.
  required final pulumi.Input<int> requestsPerPeriod,

  /// Whether counting is only performed when an origin is reached.
  required final pulumi.Input<bool> requestsToOrigin,

  /// The score threshold per period for which the action will be executed the first time.
  required final pulumi.Input<int> scorePerPeriod,

  /// A response header name provided by the origin, which contains the score to increment rate limit counter with.
  required final pulumi.Input<String> scoreResponseHeaderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'characteristics': characteristics,
      'countingExpression': countingExpression,
      'mitigationTimeout': mitigationTimeout,
      'period': period,
      'requestsPerPeriod': requestsPerPeriod,
      'requestsToOrigin': requestsToOrigin,
      'scorePerPeriod': scorePerPeriod,
      'scoreResponseHeaderName': scoreResponseHeaderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      characteristics: pulumi.decodeInput(
        map['characteristics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      countingExpression: pulumi.decodeInput(
        map['countingExpression'],
        pulumi.decodeString,
      ),
      mitigationTimeout: pulumi.decodeInput(
        map['mitigationTimeout'],
        pulumi.decodeInt,
      ),
      period: pulumi.decodeInput(map['period'], pulumi.decodeInt),
      requestsPerPeriod: pulumi.decodeInput(
        map['requestsPerPeriod'],
        pulumi.decodeInt,
      ),
      requestsToOrigin: pulumi.decodeInput(
        map['requestsToOrigin'],
        pulumi.decodeBool,
      ),
      scorePerPeriod: pulumi.decodeInput(
        map['scorePerPeriod'],
        pulumi.decodeInt,
      ),
      scoreResponseHeaderName: pulumi.decodeInput(
        map['scoreResponseHeaderName'],
        pulumi.decodeString,
      ),
    );
  }
}
