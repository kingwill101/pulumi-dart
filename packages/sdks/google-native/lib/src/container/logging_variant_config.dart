// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_variant_config_variant.dart';

/// LoggingVariantConfig specifies the behaviour of the logging component.
class const LoggingVariantConfig({
  /// Logging variant deployed on nodes.
  final pulumi.Input<LoggingVariantConfigVariant?>? variant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variant':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingVariantConfigVariant,
            String
          >(variant, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variant: pulumi.decodeEnumOptionalInput(
        map['variant'],
        LoggingVariantConfigVariant.fromValue,
      ),
    );
  }
}
