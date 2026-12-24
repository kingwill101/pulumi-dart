// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_logging_settings_by_rule_type_dns.dart';
import 'get_zero_trust_gateway_logging_settings_by_rule_type_http.dart';
import 'get_zero_trust_gateway_logging_settings_by_rule_type_l4.dart';

class const GetZeroTrustGatewayLoggingSettingsByRuleType({
  /// Configure logging settings for DNS firewall.
  required final pulumi.Input<GetZeroTrustGatewayLoggingSettingsByRuleTypeDns>
  dns,

  /// Configure logging settings for HTTP/HTTPS firewall.
  required final pulumi.Input<GetZeroTrustGatewayLoggingSettingsByRuleTypeHttp>
  http,

  /// Configure logging settings for Network firewall.
  required final pulumi.Input<GetZeroTrustGatewayLoggingSettingsByRuleTypeL4>
  l4,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dns':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayLoggingSettingsByRuleTypeDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'http':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayLoggingSettingsByRuleTypeHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'l4':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayLoggingSettingsByRuleTypeL4,
            Map<String, dynamic>
          >(l4, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dns: pulumi.decodeObjectInput(
        map['dns'],
        GetZeroTrustGatewayLoggingSettingsByRuleTypeDns.fromMap,
      ),
      http: pulumi.decodeObjectInput(
        map['http'],
        GetZeroTrustGatewayLoggingSettingsByRuleTypeHttp.fromMap,
      ),
      l4: pulumi.decodeObjectInput(
        map['l4'],
        GetZeroTrustGatewayLoggingSettingsByRuleTypeL4.fromMap,
      ),
    );
  }
}
