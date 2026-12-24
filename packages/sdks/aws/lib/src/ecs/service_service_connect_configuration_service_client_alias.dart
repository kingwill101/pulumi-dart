// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_connect_configuration_service_client_alias_test_traffic_rule.dart';

class const ServiceServiceConnectConfigurationServiceClientAlias({
  /// Name that you use in the applications of client tasks to connect to this service.
  final pulumi.Input<String?>? dnsName,

  /// Listening port number for the Service Connect proxy. This port is available inside of all of the tasks within the same namespace.
  required final pulumi.Input<int> port,

  /// Configuration block for test traffic routing rules. See below.
  final pulumi.Input<
    List<ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRule>?
  >?
  testTrafficRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'port': port,
      'testTrafficRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRule
            >,
            List<Map<String, dynamic>>
          >(
            testTrafficRules,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      testTrafficRules: pulumi.decodeOptionalInput(
        map['testTrafficRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceServiceConnectConfigurationServiceClientAliasTestTrafficRule
              .fromMap,
        ),
      ),
    );
  }
}
