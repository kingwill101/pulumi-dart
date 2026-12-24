// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an operation to be performed on the object
class const StorageTaskOperation({
  /// The operation to be performed on the object.
  required final pulumi.Input<dynamic> name,

  /// Action to be taken when the operation fails for a object.
  final pulumi.Input<dynamic>? onFailure,

  /// Action to be taken when the operation is successful for a object.
  final pulumi.Input<dynamic>? onSuccess,

  /// Key-value parameters for the operation.
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'onFailure': ?onFailure,
      'onSuccess': ?onSuccess,
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], (value) => value),
      onFailure: pulumi.decodeOptionalInput(map['onFailure'], (value) => value),
      onSuccess: pulumi.decodeOptionalInput(map['onSuccess'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
