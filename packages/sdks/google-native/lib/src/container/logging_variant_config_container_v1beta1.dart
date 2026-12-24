// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_variant_config_variant_container_v1beta1.dart';

/// LoggingVariantConfig specifies the behaviour of the logging component.
class const LoggingVariantConfigContainerV1beta1({
  /// Logging variant deployed on nodes.
  final pulumi.Input<LoggingVariantConfigVariantContainerV1beta1?>? variant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'variant':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingVariantConfigVariantContainerV1beta1,
            String
          >(variant, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variant: pulumi.decodeEnumOptionalInput(
        map['variant'],
        LoggingVariantConfigVariantContainerV1beta1.fromValue,
      ),
    );
  }
}
