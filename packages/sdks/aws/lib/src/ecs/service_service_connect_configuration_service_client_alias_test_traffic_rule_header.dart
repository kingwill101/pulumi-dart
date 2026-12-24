// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_connect_configuration_service_client_alias_test_traffic_rule_header_value.dart';

class const ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRuleHeader({
  /// Name of the HTTP header to match.
  required final pulumi.Input<String> name,

  /// Configuration block for header value matching criteria. See below.
  required final pulumi.Input<
    ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRuleHeaderValue
  >
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'value':
          pulumi.Input.mapInputValue<
            ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRuleHeaderValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRuleHeaderValue
            .fromMap,
      ),
    );
  }
}
