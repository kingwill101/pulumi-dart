// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_config_instance_size.dart';

/// Message storing the instance configuration.
class const InstanceConfig({
  /// The instance size of this the instance configuration.
  final pulumi.Input<InstanceConfigInstanceSize?>? instanceSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSize':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceConfigInstanceSize,
            String
          >(instanceSize, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSize: pulumi.decodeEnumOptionalInput(
        map['instanceSize'],
        InstanceConfigInstanceSize.fromValue,
      ),
    );
  }
}
