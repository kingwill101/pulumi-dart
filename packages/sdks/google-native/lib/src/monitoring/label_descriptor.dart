// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'label_descriptor_value_type.dart';

/// A description of a label.
class const LabelDescriptor({
  /// A human-readable description for the label.
  final pulumi.Input<String?>? description,

  /// The key for this label. The key must meet the following criteria: Does not exceed 100 characters. Matches the following regular expression: [a-zA-Z][a-zA-Z0-9_]* The first character must be an upper- or lower-case letter. The remaining characters must be letters, digits, or underscores.
  final pulumi.Input<String?>? key,

  /// The type of data that can be assigned to the label.
  final pulumi.Input<LabelDescriptorValueType?>? valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'key': ?key,
      'valueType':
          ?pulumi.Input.mapOptionalInputValue<LabelDescriptorValueType, String>(
            valueType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      valueType: pulumi.decodeEnumOptionalInput(
        map['valueType'],
        LabelDescriptorValueType.fromValue,
      ),
    );
  }
}
