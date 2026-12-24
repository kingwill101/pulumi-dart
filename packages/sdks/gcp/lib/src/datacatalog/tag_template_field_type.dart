// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_template_field_type_enum_type.dart';

class const TagTemplateFieldType({
  /// Represents an enum type.
  /// Exactly one of `primitiveType` or `enumType` must be set
  /// Structure is documented below.
  final pulumi.Input<TagTemplateFieldTypeEnumType?>? enumType,

  /// Represents primitive types - string, bool etc.
  /// Exactly one of `primitiveType` or `enumType` must be set
  /// Possible values are: `DOUBLE`, `STRING`, `BOOL`, `TIMESTAMP`, `RICHTEXT`.
  final pulumi.Input<String?>? primitiveType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enumType':
          ?pulumi.Input.mapOptionalInputValue<
            TagTemplateFieldTypeEnumType,
            Map<String, dynamic>
          >(enumType, (value) => value.toMap()),
      'primitiveType': ?primitiveType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enumType: pulumi.decodeOptionalObjectInput(
        map['enumType'],
        TagTemplateFieldTypeEnumType.fromMap,
      ),
      primitiveType: pulumi.decodeOptionalInput(
        map['primitiveType'],
        pulumi.decodeString,
      ),
    );
  }
}
