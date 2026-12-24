// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_error_rule.dart';

/// Customize service error responses. For example, list any service specific protobuf types that can appear in error detail lists of error responses. Example: custom_error: types: - google.foo.v1.CustomError - google.foo.v1.AnotherError
class const CustomError({
  /// The list of custom error rules that apply to individual API messages. **NOTE:** All service configuration rules follow "last one wins" order.
  final pulumi.Input<List<CustomErrorRule>?>? rules,

  /// The list of custom error detail types, e.g. 'google.foo.v1.CustomError'.
  final pulumi.Input<List<String>?>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomErrorRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<CustomErrorRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'types': ?types,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, CustomErrorRule.fromMap),
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
