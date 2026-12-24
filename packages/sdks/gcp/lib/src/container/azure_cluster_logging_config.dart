// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_cluster_logging_config_component_config.dart';

class const AzureClusterLoggingConfig({
  /// Configuration of the logging components.
  final pulumi.Input<AzureClusterLoggingConfigComponentConfig?>?
  componentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AzureClusterLoggingConfigComponentConfig,
            Map<String, dynamic>
          >(componentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentConfig: pulumi.decodeOptionalObjectInput(
        map['componentConfig'],
        AzureClusterLoggingConfigComponentConfig.fromMap,
      ),
    );
  }
}
