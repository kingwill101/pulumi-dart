// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_logging_settings_by_rule_type_dns.dart';
import 'zero_trust_gateway_logging_settings_by_rule_type_http.dart';
import 'zero_trust_gateway_logging_settings_by_rule_type_l4.dart';

class const ZeroTrustGatewayLoggingSettingsByRuleType({
  /// Configure logging settings for DNS firewall.
  final pulumi.Input<ZeroTrustGatewayLoggingSettingsByRuleTypeDns?>? dns,

  /// Configure logging settings for HTTP/HTTPS firewall.
  final pulumi.Input<ZeroTrustGatewayLoggingSettingsByRuleTypeHttp?>? http,

  /// Configure logging settings for Network firewall.
  final pulumi.Input<ZeroTrustGatewayLoggingSettingsByRuleTypeL4?>? l4,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dns':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewayLoggingSettingsByRuleTypeDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewayLoggingSettingsByRuleTypeHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'l4':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewayLoggingSettingsByRuleTypeL4,
            Map<String, dynamic>
          >(l4, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dns: pulumi.decodeOptionalObjectInput(
        map['dns'],
        ZeroTrustGatewayLoggingSettingsByRuleTypeDns.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        ZeroTrustGatewayLoggingSettingsByRuleTypeHttp.fromMap,
      ),
      l4: pulumi.decodeOptionalObjectInput(
        map['l4'],
        ZeroTrustGatewayLoggingSettingsByRuleTypeL4.fromMap,
      ),
    );
  }
}
