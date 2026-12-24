// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_variant_config_response.dart';

/// NodePoolLoggingConfig specifies logging configuration for nodepools.
class const NodePoolLoggingConfigResponse({
  /// Logging variant configuration.
  required final pulumi.Input<LoggingVariantConfigResponse> variantConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variantConfig':
          pulumi.Input.mapInputValue<
            LoggingVariantConfigResponse,
            Map<String, dynamic>
          >(variantConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variantConfig: pulumi.decodeObjectInput(
        map['variantConfig'],
        LoggingVariantConfigResponse.fromMap,
      ),
    );
  }
}
