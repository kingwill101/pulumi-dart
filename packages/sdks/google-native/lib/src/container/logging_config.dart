// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_component_config.dart';

/// LoggingConfig is cluster logging configuration.
class const LoggingConfig({
  /// Logging components configuration
  final pulumi.Input<LoggingComponentConfig?>? componentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingComponentConfig,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentConfig: pulumi.decodeOptionalObjectInput(
        map['componentConfig'],
        LoggingComponentConfig.fromMap,
      ),
    );
  }
}
