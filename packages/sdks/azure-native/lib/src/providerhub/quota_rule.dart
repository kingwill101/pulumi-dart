// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_quota_rule.dart';

class const QuotaRule({
  /// The location rules.
  final pulumi.Input<List<LocationQuotaRule>?>? locationRules,

  /// The quota policy.
  final pulumi.Input<dynamic>? quotaPolicy,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocationQuotaRule>,
            List<Map<String, dynamic>>
          >(
            locationRules,
            (value) =>
                pulumi.Input.encodeList<
                  LocationQuotaRule,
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
        (value) => pulumi.decodeObjectList(value, LocationQuotaRule.fromMap),
      ),
      quotaPolicy: pulumi.decodeOptionalInput(
        map['quotaPolicy'],
        (value) => value,
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
