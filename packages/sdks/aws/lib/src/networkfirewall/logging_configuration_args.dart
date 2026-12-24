// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_configuration_logging_configuration.dart';

/// {@template pulumi_networkfirewall_logging_configuration_logging_configuration_args_doc}
/// The set of arguments for LoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_networkfirewall_logging_configuration_logging_configuration_args_doc}
class const LoggingConfigurationArgs({
  /// Whether to enable the detailed firewall monitoring dashboard on the firewall. Defaults to `false`.
  final pulumi.Input<bool?>? enableMonitoringDashboard,

  /// ARN of the Network Firewall firewall.
  required final pulumi.Input<String> firewallArn,

  /// Configuration block describing how AWS Network Firewall performs logging for a firewall. See `loggingConfiguration` Block below for details.
  required final pulumi.Input<LoggingConfigurationLoggingConfiguration>
  loggingConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMonitoringDashboard': ?enableMonitoringDashboard,
      'firewallArn': firewallArn,
      'loggingConfiguration':
          pulumi.Input.mapInputValue<
            LoggingConfigurationLoggingConfiguration,
            Map<String, dynamic>
          >(loggingConfiguration, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMonitoringDashboard: pulumi.decodeOptionalInput(
        map['enableMonitoringDashboard'],
        pulumi.decodeBool,
      ),
      firewallArn: pulumi.decodeInput(map['firewallArn'], pulumi.decodeString),
      loggingConfiguration: pulumi.decodeObjectInput(
        map['loggingConfiguration'],
        LoggingConfigurationLoggingConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
