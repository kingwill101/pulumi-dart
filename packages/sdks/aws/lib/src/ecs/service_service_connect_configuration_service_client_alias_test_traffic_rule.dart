// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_connect_configuration_service_client_alias_test_traffic_rule_header.dart';

class const ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRule({
  /// Configuration block for header-based routing rules. See below.
  final pulumi.Input<
    ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRuleHeader?
  >?
  header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRuleHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRuleHeader
            .fromMap,
      ),
    );
  }
}
