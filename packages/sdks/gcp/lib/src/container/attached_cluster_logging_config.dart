// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attached_cluster_logging_config_component_config.dart';

class const AttachedClusterLoggingConfig({
  /// The configuration of the logging components
  /// Structure is documented below.
  final pulumi.Input<AttachedClusterLoggingConfigComponentConfig?>?
  componentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AttachedClusterLoggingConfigComponentConfig,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentConfig: pulumi.decodeOptionalObjectInput(
        map['componentConfig'],
        AttachedClusterLoggingConfigComponentConfig.fromMap,
      ),
    );
  }
}
