// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A description of a label.
class const LabelDescriptorResponse({
  /// A human-readable description for the label.
  required final pulumi.Input<String> description,

  /// The label key.
  required final pulumi.Input<String> key,

  /// The type of data that can be assigned to the label.
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'key': key,
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
