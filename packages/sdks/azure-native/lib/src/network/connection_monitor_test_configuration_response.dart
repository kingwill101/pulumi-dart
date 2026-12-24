// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_http_configuration_response.dart';
import 'connection_monitor_icmp_configuration_response.dart';
import 'connection_monitor_success_threshold_response.dart';
import 'connection_monitor_tcp_configuration_response.dart';

/// Describes a connection monitor test configuration.
class const ConnectionMonitorTestConfigurationResponse({
  /// The parameters used to perform test evaluation over HTTP.
  final pulumi.Input<ConnectionMonitorHttpConfigurationResponse?>?
  httpConfiguration,

  /// The parameters used to perform test evaluation over ICMP.
  final pulumi.Input<ConnectionMonitorIcmpConfigurationResponse?>?
  icmpConfiguration,

  /// The name of the connection monitor test configuration.
  required final pulumi.Input<String> name,

  /// The preferred IP version to use in test evaluation. The connection monitor may choose to use a different version depending on other parameters.
  final pulumi.Input<String?>? preferredIPVersion,

  /// The protocol to use in test evaluation.
  required final pulumi.Input<String> protocol,

  /// The threshold for declaring a test successful.
  final pulumi.Input<ConnectionMonitorSuccessThresholdResponse?>?
  successThreshold,

  /// The parameters used to perform test evaluation over TCP.
  final pulumi.Input<ConnectionMonitorTcpConfigurationResponse?>?
  tcpConfiguration,

  /// The frequency of test evaluation, in seconds.
  final pulumi.Input<int?>? testFrequencySec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorHttpConfigurationResponse,
            Map<String, dynamic>
          >(httpConfiguration, (value) => value.toMap()),
      'icmpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorIcmpConfigurationResponse,
            Map<String, dynamic>
          >(icmpConfiguration, (value) => value.toMap()),
      'name': name,
      'preferredIPVersion': ?preferredIPVersion,
      'protocol': protocol,
      'successThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorSuccessThresholdResponse,
            Map<String, dynamic>
          >(successThreshold, (value) => value.toMap()),
      'tcpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorTcpConfigurationResponse,
            Map<String, dynamic>
          >(tcpConfiguration, (value) => value.toMap()),
      'testFrequencySec': ?testFrequencySec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpConfiguration: pulumi.decodeOptionalObjectInput(
        map['httpConfiguration'],
        ConnectionMonitorHttpConfigurationResponse.fromMap,
      ),
      icmpConfiguration: pulumi.decodeOptionalObjectInput(
        map['icmpConfiguration'],
        ConnectionMonitorIcmpConfigurationResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      preferredIPVersion: pulumi.decodeOptionalInput(
        map['preferredIPVersion'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      successThreshold: pulumi.decodeOptionalObjectInput(
        map['successThreshold'],
        ConnectionMonitorSuccessThresholdResponse.fromMap,
      ),
      tcpConfiguration: pulumi.decodeOptionalObjectInput(
        map['tcpConfiguration'],
        ConnectionMonitorTcpConfigurationResponse.fromMap,
      ),
      testFrequencySec: pulumi.decodeOptionalInput(
        map['testFrequencySec'],
        pulumi.decodeInt,
      ),
    );
  }
}
