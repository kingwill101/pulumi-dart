// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fabric model properties.
class const FabricModelProperties({
  /// Fabric model custom properties.
  required final pulumi.Input<dynamic> customProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customProperties': customProperties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
    );
  }
}
