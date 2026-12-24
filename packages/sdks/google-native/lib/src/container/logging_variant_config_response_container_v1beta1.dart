// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LoggingVariantConfig specifies the behaviour of the logging component.
class const LoggingVariantConfigResponseContainerV1beta1({
  /// Logging variant deployed on nodes.
  required final pulumi.Input<String> variant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'variant': variant};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      variant: pulumi.decodeInput(map['variant'], pulumi.decodeString),
    );
  }
}
