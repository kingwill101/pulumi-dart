// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_component_config_container_v1beta1.dart';

/// LoggingConfig is cluster logging configuration.
class const LoggingConfigContainerV1beta1({
  /// Logging components configuration
  final pulumi.Input<LoggingComponentConfigContainerV1beta1?>? componentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingComponentConfigContainerV1beta1,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentConfig: pulumi.decodeOptionalObjectInput(
        map['componentConfig'],
        LoggingComponentConfigContainerV1beta1.fromMap,
      ),
    );
  }
}
