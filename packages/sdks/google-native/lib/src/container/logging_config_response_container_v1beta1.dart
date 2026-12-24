// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_component_config_response_container_v1beta1.dart';

/// LoggingConfig is cluster logging configuration.
class const LoggingConfigResponseContainerV1beta1({
  /// Logging components configuration
  required final pulumi.Input<LoggingComponentConfigResponseContainerV1beta1>
  componentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentConfig':
          pulumi.Input.mapInputValue<
            LoggingComponentConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentConfig: pulumi.decodeObjectInput(
        map['componentConfig'],
        LoggingComponentConfigResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
