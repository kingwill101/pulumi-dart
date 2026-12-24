// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replication extension model properties.
class const ReplicationExtensionModelProperties({
  /// Replication extension model custom properties.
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
