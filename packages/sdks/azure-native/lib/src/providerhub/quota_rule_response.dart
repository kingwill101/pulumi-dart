// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_quota_rule_response.dart';

class const QuotaRuleResponse({
  /// The location rules.
  final pulumi.Input<List<LocationQuotaRuleResponse>?>? locationRules,

  /// The quota policy.
  final pulumi.Input<String?>? quotaPolicy,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocationQuotaRuleResponse>,
            List<Map<String, dynamic>>
          >(
            locationRules,
            (value) =>
                pulumi.Input.encodeList<
                  LocationQuotaRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quotaPolicy': ?quotaPolicy,
      'requiredFeatures': ?requiredFeatures,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationRules: pulumi.decodeOptionalInput(
        map['locationRules'],
        (value) =>
            pulumi.decodeObjectList(value, LocationQuotaRuleResponse.fromMap),
      ),
      quotaPolicy: pulumi.decodeOptionalInput(
        map['quotaPolicy'],
        pulumi.decodeString,
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
