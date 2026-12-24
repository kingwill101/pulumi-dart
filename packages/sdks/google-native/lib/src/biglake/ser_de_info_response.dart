// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Serializer and deserializer information.
class const SerDeInfoResponse({
  /// The fully qualified Java class name of the serialization library.
  required final pulumi.Input<String> serializationLib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serializationLib': serializationLib};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serializationLib: pulumi.decodeInput(
        map['serializationLib'],
        pulumi.decodeString,
      ),
    );
  }
}
