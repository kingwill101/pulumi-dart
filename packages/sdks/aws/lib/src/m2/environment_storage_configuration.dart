// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_storage_configuration_efs.dart';
import 'environment_storage_configuration_fsx.dart';

class const EnvironmentStorageConfiguration({
  final pulumi.Input<EnvironmentStorageConfigurationEfs?>? efs,
  final pulumi.Input<EnvironmentStorageConfigurationFsx?>? fsx,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'efs':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentStorageConfigurationEfs,
            Map<String, dynamic>
          >(efs, (value) => value.toMap()),
      'fsx':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentStorageConfigurationFsx,
            Map<String, dynamic>
          >(fsx, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      efs: pulumi.decodeOptionalObjectInput(
        map['efs'],
        EnvironmentStorageConfigurationEfs.fromMap,
      ),
      fsx: pulumi.decodeOptionalObjectInput(
        map['fsx'],
        EnvironmentStorageConfigurationFsx.fromMap,
      ),
    );
  }
}
