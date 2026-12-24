// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagementPolicyRuleFiltersMatchBlobIndexTag({
  /// The filter tag name used for tag based filtering for blob objects.
  required final pulumi.Input<String> name,

  /// The comparison operator which is used for object comparison and filtering. Possible value is `==`. Defaults to `==`.
  final pulumi.Input<String?>? operation,

  /// The filter tag value used for tag based filtering for blob objects.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'operation': ?operation,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      operation: pulumi.decodeOptionalInput(
        map['operation'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
