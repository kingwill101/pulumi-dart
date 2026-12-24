// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclDataProtectionConfigDataProtectionField({
  /// Array of strings to specify the keys to protect for the specified field type. If you don't specify any key, then all keys for the field type are protected.
  final pulumi.Input<List<String>?>? fieldKeys,

  /// Web request component type to protect. Valid Values are `SINGLE_HEADER`, `SINGLE_COOKIE`, `SINGLE_QUERY_ARGUMENT`, `QUERY_STRING`, `BODY`.
  required final pulumi.Input<String> fieldType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fieldKeys': ?fieldKeys, 'fieldType': fieldType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldKeys: pulumi.decodeOptionalInput(
        map['fieldKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fieldType: pulumi.decodeInput(map['fieldType'], pulumi.decodeString),
    );
  }
}
