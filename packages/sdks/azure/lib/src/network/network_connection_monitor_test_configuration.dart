// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_connection_monitor_test_configuration_http_configuration.dart';
import 'network_connection_monitor_test_configuration_icmp_configuration.dart';
import 'network_connection_monitor_test_configuration_success_threshold.dart';
import 'network_connection_monitor_test_configuration_tcp_configuration.dart';

class const NetworkConnectionMonitorTestConfiguration({
  /// A `httpConfiguration` block as defined below.
  final pulumi.Input<
    NetworkConnectionMonitorTestConfigurationHttpConfiguration?
  >?
  httpConfiguration,

  /// A `icmpConfiguration` block as defined below.
  final pulumi.Input<
    NetworkConnectionMonitorTestConfigurationIcmpConfiguration?
  >?
  icmpConfiguration,

  /// The name of test configuration for the Network Connection Monitor.
  required final pulumi.Input<String> name,

  /// The preferred IP version which is used in the test evaluation. Possible values are `IPv4` and `IPv6`.
  final pulumi.Input<String?>? preferredIpVersion,

  /// The protocol used to evaluate tests. Possible values are `Tcp`, `Http` and `Icmp`.
  required final pulumi.Input<String> protocol,

  /// A `successThreshold` block as defined below.
  final pulumi.Input<
    NetworkConnectionMonitorTestConfigurationSuccessThreshold?
  >?
  successThreshold,

  /// A `tcpConfiguration` block as defined below.
  final pulumi.Input<
    NetworkConnectionMonitorTestConfigurationTcpConfiguration?
  >?
  tcpConfiguration,

  /// The time interval in seconds at which the test evaluation will happen. Defaults to `60`.
  final pulumi.Input<int?>? testFrequencyInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConnectionMonitorTestConfigurationHttpConfiguration,
            Map<String, dynamic>
          >(httpConfiguration, (value) => value.toMap()),
      'icmpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConnectionMonitorTestConfigurationIcmpConfiguration,
            Map<String, dynamic>
          >(icmpConfiguration, (value) => value.toMap()),
      'name': name,
      'preferredIpVersion': ?preferredIpVersion,
      'protocol': protocol,
      'successThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConnectionMonitorTestConfigurationSuccessThreshold,
            Map<String, dynamic>
          >(successThreshold, (value) => value.toMap()),
      'tcpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConnectionMonitorTestConfigurationTcpConfiguration,
            Map<String, dynamic>
          >(tcpConfiguration, (value) => value.toMap()),
      'testFrequencyInSeconds': ?testFrequencyInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpConfiguration: pulumi.decodeOptionalObjectInput(
        map['httpConfiguration'],
        NetworkConnectionMonitorTestConfigurationHttpConfiguration.fromMap,
      ),
      icmpConfiguration: pulumi.decodeOptionalObjectInput(
        map['icmpConfiguration'],
        NetworkConnectionMonitorTestConfigurationIcmpConfiguration.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      preferredIpVersion: pulumi.decodeOptionalInput(
        map['preferredIpVersion'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      successThreshold: pulumi.decodeOptionalObjectInput(
        map['successThreshold'],
        NetworkConnectionMonitorTestConfigurationSuccessThreshold.fromMap,
      ),
      tcpConfiguration: pulumi.decodeOptionalObjectInput(
        map['tcpConfiguration'],
        NetworkConnectionMonitorTestConfigurationTcpConfiguration.fromMap,
      ),
      testFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['testFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
