// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_configuration_logging_configuration.dart';

/// Input properties used for looking up and filtering LoggingConfiguration resources.
class const LoggingConfigurationState({
  /// Whether to enable the detailed firewall monitoring dashboard on the firewall. Defaults to `false`.
  final pulumi.Input<bool?>? enableMonitoringDashboard,

  /// ARN of the Network Firewall firewall.
  final pulumi.Input<String?>? firewallArn,

  /// Configuration block describing how AWS Network Firewall performs logging for a firewall. See `loggingConfiguration` Block below for details.
  final pulumi.Input<LoggingConfigurationLoggingConfiguration?>?
  loggingConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMonitoringDashboard': ?enableMonitoringDashboard,
      'firewallArn': ?firewallArn,
      'loggingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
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
      firewallArn: pulumi.decodeOptionalInput(
        map['firewallArn'],
        pulumi.decodeString,
      ),
      loggingConfiguration: pulumi.decodeOptionalObjectInput(
        map['loggingConfiguration'],
        LoggingConfigurationLoggingConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
