// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_configuration_execute_command_configuration.dart';
import 'cluster_configuration_managed_storage_configuration.dart';

class const ClusterConfiguration({
  /// Details of the execute command configuration. See `executeCommandConfiguration` Block for details.
  final pulumi.Input<ClusterConfigurationExecuteCommandConfiguration?>?
  executeCommandConfiguration,

  /// Details of the managed storage configuration. See `managedStorageConfiguration` Block for details.
  final pulumi.Input<ClusterConfigurationManagedStorageConfiguration?>?
  managedStorageConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executeCommandConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigurationExecuteCommandConfiguration,
            Map<String, dynamic>
          >(executeCommandConfiguration, (value) => value.toMap()),
      'managedStorageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigurationManagedStorageConfiguration,
            Map<String, dynamic>
          >(managedStorageConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executeCommandConfiguration: pulumi.decodeOptionalObjectInput(
        map['executeCommandConfiguration'],
        ClusterConfigurationExecuteCommandConfiguration.fromMap,
      ),
      managedStorageConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedStorageConfiguration'],
        ClusterConfigurationManagedStorageConfiguration.fromMap,
      ),
    );
  }
}
