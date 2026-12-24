// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_variant_config.dart';

/// NodePoolLoggingConfig specifies logging configuration for nodepools.
class const NodePoolLoggingConfig({
  /// Logging variant configuration.
  final pulumi.Input<LoggingVariantConfig?>? variantConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variantConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingVariantConfig,
            Map<String, dynamic>
          >(variantConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variantConfig: pulumi.decodeOptionalObjectInput(
        map['variantConfig'],
        LoggingVariantConfig.fromMap,
      ),
    );
  }
}
