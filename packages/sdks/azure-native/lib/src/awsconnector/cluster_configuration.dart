// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execute_command_configuration.dart';

/// Definition of ClusterConfiguration
class const ClusterConfiguration({
  /// The details of the execute command configuration. The details of the execute command configuration.
  final pulumi.Input<ExecuteCommandConfiguration?>? executeCommandConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executeCommandConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExecuteCommandConfiguration,
            Map<String, dynamic>
          >(executeCommandConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executeCommandConfiguration: pulumi.decodeOptionalObjectInput(
        map['executeCommandConfiguration'],
        ExecuteCommandConfiguration.fromMap,
      ),
    );
  }
}
