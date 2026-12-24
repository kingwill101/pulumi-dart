// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_task_definition_container_definition_log_configuration_secret_option.dart';

class const DaemonTaskDefinitionContainerDefinitionLogConfiguration({
  /// Log driver to use for the container. Valid values: `json-file`, `syslog`, `journald`, `gelf`, `fluentd`, `awslogs`, `splunk`, `awsfirelens`.
  required final pulumi.Input<String> logDriver,

  /// Configuration options to send to the log driver.
  final pulumi.Input<Map<String, String>?>? options,

  /// Secrets to pass to the log configuration. Detailed below.
  final pulumi.Input<
    List<DaemonTaskDefinitionContainerDefinitionLogConfigurationSecretOption>?
  >?
  secretOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDriver': logDriver,
      'options': ?options,
      'secretOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DaemonTaskDefinitionContainerDefinitionLogConfigurationSecretOption
            >,
            List<Map<String, dynamic>>
          >(
            secretOptions,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionLogConfigurationSecretOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDriver: pulumi.decodeInput(map['logDriver'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secretOptions: pulumi.decodeOptionalInput(
        map['secretOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionLogConfigurationSecretOption
              .fromMap,
        ),
      ),
    );
  }
}
