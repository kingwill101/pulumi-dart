// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'throttling_rule_response.dart';

/// The call rate limit Cognitive Services account.
class const CallRateLimitResponse({
  /// The count value of Call Rate Limit.
  final pulumi.Input<double?>? count,

  /// The renewal period in seconds of Call Rate Limit.
  final pulumi.Input<double?>? renewalPeriod,
  final pulumi.Input<List<ThrottlingRuleResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'renewalPeriod': ?renewalPeriod,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThrottlingRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ThrottlingRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeNumber),
      renewalPeriod: pulumi.decodeOptionalInput(
        map['renewalPeriod'],
        pulumi.decodeNumber,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, ThrottlingRuleResponse.fromMap),
      ),
    );
  }
}
