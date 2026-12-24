// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_configuration_execute_command_configuration_log_configuration.dart';

class const ClusterConfigurationExecuteCommandConfiguration({
  /// KMS key ID to encrypt the data between the local client and the container.
  final pulumi.Input<String?>? kmsKeyId,

  /// Log configuration for the results of the execute command actions. Required when `logging` is `OVERRIDE`. See `logConfiguration` Block for details.
  final pulumi.Input<
    ClusterConfigurationExecuteCommandConfigurationLogConfiguration?
  >?
  logConfiguration,

  /// Log setting to use for redirecting logs for your execute command results. Valid values: `NONE`, `DEFAULT`, `OVERRIDE`.
  final pulumi.Input<String?>? logging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigurationExecuteCommandConfigurationLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'logging': ?logging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        ClusterConfigurationExecuteCommandConfigurationLogConfiguration.fromMap,
      ),
      logging: pulumi.decodeOptionalInput(map['logging'], pulumi.decodeString),
    );
  }
}
