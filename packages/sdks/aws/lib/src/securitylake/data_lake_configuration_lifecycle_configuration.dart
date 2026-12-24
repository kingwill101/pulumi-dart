// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_configuration_lifecycle_configuration_expiration.dart';
import 'data_lake_configuration_lifecycle_configuration_transition.dart';

class const DataLakeConfigurationLifecycleConfiguration({
  /// Provides data expiration details of Amazon Security Lake object.
  final pulumi.Input<DataLakeConfigurationLifecycleConfigurationExpiration?>?
  expiration,

  /// Provides data storage transition details of Amazon Security Lake object.
  final pulumi.Input<
    List<DataLakeConfigurationLifecycleConfigurationTransition>?
  >?
  transitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeConfigurationLifecycleConfigurationExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'transitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataLakeConfigurationLifecycleConfigurationTransition>,
            List<Map<String, dynamic>>
          >(
            transitions,
            (value) =>
                pulumi.Input.encodeList<
                  DataLakeConfigurationLifecycleConfigurationTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        DataLakeConfigurationLifecycleConfigurationExpiration.fromMap,
      ),
      transitions: pulumi.decodeOptionalInput(
        map['transitions'],
        (value) => pulumi.decodeObjectList(
          value,
          DataLakeConfigurationLifecycleConfigurationTransition.fromMap,
        ),
      ),
    );
  }
}
