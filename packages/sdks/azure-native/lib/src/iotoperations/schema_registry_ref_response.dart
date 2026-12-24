// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The reference to the Schema Registry for this AIO Instance.
class const SchemaRegistryRefResponse({
  /// The resource ID of the Schema Registry.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceId': resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
