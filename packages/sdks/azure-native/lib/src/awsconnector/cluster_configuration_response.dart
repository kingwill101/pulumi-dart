// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execute_command_configuration_response.dart';

/// Definition of ClusterConfiguration
class const ClusterConfigurationResponse({
  /// The details of the execute command configuration. The details of the execute command configuration.
  final pulumi.Input<ExecuteCommandConfigurationResponse?>?
  executeCommandConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executeCommandConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExecuteCommandConfigurationResponse,
            Map<String, dynamic>
          >(executeCommandConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executeCommandConfiguration: pulumi.decodeOptionalObjectInput(
        map['executeCommandConfiguration'],
        ExecuteCommandConfigurationResponse.fromMap,
      ),
    );
  }
}
