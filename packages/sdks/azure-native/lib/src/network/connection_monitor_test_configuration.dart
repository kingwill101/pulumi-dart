// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_monitor_http_configuration.dart';
import 'connection_monitor_icmp_configuration.dart';
import 'connection_monitor_success_threshold.dart';
import 'connection_monitor_tcp_configuration.dart';

/// Describes a connection monitor test configuration.
class const ConnectionMonitorTestConfiguration({
  /// The parameters used to perform test evaluation over HTTP.
  final pulumi.Input<ConnectionMonitorHttpConfiguration?>? httpConfiguration,

  /// The parameters used to perform test evaluation over ICMP.
  final pulumi.Input<ConnectionMonitorIcmpConfiguration?>? icmpConfiguration,

  /// The name of the connection monitor test configuration.
  required final pulumi.Input<String> name,

  /// The preferred IP version to use in test evaluation. The connection monitor may choose to use a different version depending on other parameters.
  final pulumi.Input<dynamic>? preferredIPVersion,

  /// The protocol to use in test evaluation.
  required final pulumi.Input<dynamic> protocol,

  /// The threshold for declaring a test successful.
  final pulumi.Input<ConnectionMonitorSuccessThreshold?>? successThreshold,

  /// The parameters used to perform test evaluation over TCP.
  final pulumi.Input<ConnectionMonitorTcpConfiguration?>? tcpConfiguration,

  /// The frequency of test evaluation, in seconds.
  final pulumi.Input<int?>? testFrequencySec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorHttpConfiguration,
            Map<String, dynamic>
          >(httpConfiguration, (value) => value.toMap()),
      'icmpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorIcmpConfiguration,
            Map<String, dynamic>
          >(icmpConfiguration, (value) => value.toMap()),
      'name': name,
      'preferredIPVersion': ?preferredIPVersion,
      'protocol': protocol,
      'successThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorSuccessThreshold,
            Map<String, dynamic>
          >(successThreshold, (value) => value.toMap()),
      'tcpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionMonitorTcpConfiguration,
            Map<String, dynamic>
          >(tcpConfiguration, (value) => value.toMap()),
      'testFrequencySec': ?testFrequencySec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpConfiguration: pulumi.decodeOptionalObjectInput(
        map['httpConfiguration'],
        ConnectionMonitorHttpConfiguration.fromMap,
      ),
      icmpConfiguration: pulumi.decodeOptionalObjectInput(
        map['icmpConfiguration'],
        ConnectionMonitorIcmpConfiguration.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      preferredIPVersion: pulumi.decodeOptionalInput(
        map['preferredIPVersion'],
        (value) => value,
      ),
      protocol: pulumi.decodeInput(map['protocol'], (value) => value),
      successThreshold: pulumi.decodeOptionalObjectInput(
        map['successThreshold'],
        ConnectionMonitorSuccessThreshold.fromMap,
      ),
      tcpConfiguration: pulumi.decodeOptionalObjectInput(
        map['tcpConfiguration'],
        ConnectionMonitorTcpConfiguration.fromMap,
      ),
      testFrequencySec: pulumi.decodeOptionalInput(
        map['testFrequencySec'],
        pulumi.decodeInt,
      ),
    );
  }
}
