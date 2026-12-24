// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ParameterMetadataEnumOption specifies the option shown in the enum form.
class const ParameterMetadataEnumOptionResponse({
  /// Optional. The description to display for the enum option.
  required final pulumi.Input<String> description,

  /// Optional. The label to display for the enum option.
  required final pulumi.Input<String> label,

  /// The value of the enum option.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'label': label,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
