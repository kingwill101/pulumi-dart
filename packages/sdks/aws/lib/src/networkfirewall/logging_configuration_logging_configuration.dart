// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_configuration_logging_configuration_log_destination_config.dart';

class const LoggingConfigurationLoggingConfiguration({
  /// Set of configuration blocks describing the logging details for a firewall. See `logDestinationConfig` Block below for details. At most, only Three blocks can be specified; one for `FLOW` logs and one for `ALERT` logs and one for `TLS` logs.
  required final pulumi.Input<
    List<LoggingConfigurationLoggingConfigurationLogDestinationConfig>
  >
  logDestinationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDestinationConfigs':
          pulumi.Input.mapInputValue<
            List<LoggingConfigurationLoggingConfigurationLogDestinationConfig>,
            List<Map<String, dynamic>>
          >(
            logDestinationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  LoggingConfigurationLoggingConfigurationLogDestinationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDestinationConfigs: pulumi.decodeInput(
        map['logDestinationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          LoggingConfigurationLoggingConfigurationLogDestinationConfig.fromMap,
        ),
      ),
    );
  }
}
