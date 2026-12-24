// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_model_sku_rate_limit_rule_pattern_properties_response.dart';

class const EndpointModelSkuRateLimitRulePropertiesResponse({
  final pulumi.Input<double?>? count,

  /// If the dynamic throttling is enabled.
  final pulumi.Input<bool?>? dynamicThrottlingEnabled,
  final pulumi.Input<String?>? key,
  final pulumi.Input<
    List<EndpointModelSkuRateLimitRulePatternPropertiesResponse>?
  >?
  matchPatterns,
  final pulumi.Input<double?>? minCount,
  final pulumi.Input<double?>? renewalPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'dynamicThrottlingEnabled': ?dynamicThrottlingEnabled,
      'key': ?key,
      'matchPatterns':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointModelSkuRateLimitRulePatternPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            matchPatterns,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointModelSkuRateLimitRulePatternPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minCount': ?minCount,
      'renewalPeriod': ?renewalPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeNumber),
      dynamicThrottlingEnabled: pulumi.decodeOptionalInput(
        map['dynamicThrottlingEnabled'],
        pulumi.decodeBool,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      matchPatterns: pulumi.decodeOptionalInput(
        map['matchPatterns'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointModelSkuRateLimitRulePatternPropertiesResponse.fromMap,
        ),
      ),
      minCount: pulumi.decodeOptionalInput(
        map['minCount'],
        pulumi.decodeNumber,
      ),
      renewalPeriod: pulumi.decodeOptionalInput(
        map['renewalPeriod'],
        pulumi.decodeNumber,
      ),
    );
  }
}
