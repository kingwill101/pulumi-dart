// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_cluster_logging_config_component_config.dart';

class const AwsClusterLoggingConfig({
  /// Configuration of the logging components.
  final pulumi.Input<AwsClusterLoggingConfigComponentConfig?>? componentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterLoggingConfigComponentConfig,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentConfig: pulumi.decodeOptionalObjectInput(
        map['componentConfig'],
        AwsClusterLoggingConfigComponentConfig.fromMap,
      ),
    );
  }
}
