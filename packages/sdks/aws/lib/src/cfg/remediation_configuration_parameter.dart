// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RemediationConfigurationParameter({
  /// Name of the attribute.
  required final pulumi.Input<String> name,

  /// Value is dynamic and changes at run-time.
  final pulumi.Input<String?>? resourceValue,

  /// Value is static and does not change at run-time.
  final pulumi.Input<String?>? staticValue,

  /// List of static values.
  final pulumi.Input<List<String>?>? staticValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceValue': ?resourceValue,
      'staticValue': ?staticValue,
      'staticValues': ?staticValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceValue: pulumi.decodeOptionalInput(
        map['resourceValue'],
        pulumi.decodeString,
      ),
      staticValue: pulumi.decodeOptionalInput(
        map['staticValue'],
        pulumi.decodeString,
      ),
      staticValues: pulumi.decodeOptionalInput(
        map['staticValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
