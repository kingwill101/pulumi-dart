// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_template_field_type_enum_type_allowed_value.dart';

class const TagTemplateFieldTypeEnumType({
  /// The set of allowed values for this enum. The display names of the
  /// values must be case-insensitively unique within this set. Currently,
  /// enum values can only be added to the list of allowed values. Deletion
  /// and renaming of enum values are not supported.
  /// Can have up to 500 allowed values.
  /// Structure is documented below.
  required final pulumi.Input<List<TagTemplateFieldTypeEnumTypeAllowedValue>>
  allowedValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues':
          pulumi.Input.mapInputValue<
            List<TagTemplateFieldTypeEnumTypeAllowedValue>,
            List<Map<String, dynamic>>
          >(
            allowedValues,
            (value) =>
                pulumi.Input.encodeList<
                  TagTemplateFieldTypeEnumTypeAllowedValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeInput(
        map['allowedValues'],
        (value) => pulumi.decodeObjectList(
          value,
          TagTemplateFieldTypeEnumTypeAllowedValue.fromMap,
        ),
      ),
    );
  }
}
