// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_model_sku_rate_limit_rule_properties_response.dart';

class const EndpointModelSkuRateLimitPropertiesResponse({
  /// The count value of Call Rate Limit.
  final pulumi.Input<double?>? count,

  /// The renewal period in seconds of Call Rate Limit.
  final pulumi.Input<double?>? renewalPeriod,

  /// The call rate limit for the model.
  final pulumi.Input<List<EndpointModelSkuRateLimitRulePropertiesResponse>?>?
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'renewalPeriod': ?renewalPeriod,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointModelSkuRateLimitRulePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointModelSkuRateLimitRulePropertiesResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          EndpointModelSkuRateLimitRulePropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
