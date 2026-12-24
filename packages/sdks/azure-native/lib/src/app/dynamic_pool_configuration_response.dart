// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_configuration_response.dart';

/// Dynamic pool configuration.
class const DynamicPoolConfigurationResponse({
  /// The lifecycle configuration of a session in the dynamic session pool
  final pulumi.Input<LifecycleConfigurationResponse?>? lifecycleConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lifecycleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LifecycleConfigurationResponse,
            Map<String, dynamic>
          >(lifecycleConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lifecycleConfiguration: pulumi.decodeOptionalObjectInput(
        map['lifecycleConfiguration'],
        LifecycleConfigurationResponse.fromMap,
      ),
    );
  }
}
