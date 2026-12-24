// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_variant_config_container_v1beta1.dart';

/// NodePoolLoggingConfig specifies logging configuration for nodepools.
class const NodePoolLoggingConfigContainerV1beta1({
  /// Logging variant configuration.
  final pulumi.Input<LoggingVariantConfigContainerV1beta1?>? variantConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variantConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingVariantConfigContainerV1beta1,
            Map<String, dynamic>
          >(variantConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variantConfig: pulumi.decodeOptionalObjectInput(
        map['variantConfig'],
        LoggingVariantConfigContainerV1beta1.fromMap,
      ),
    );
  }
}
