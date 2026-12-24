// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTestablePermissionsPermission({
  /// Whether the corresponding API has been enabled for the resource.
  required final pulumi.Input<bool> apiDisabled,

  /// The level of support for custom roles. Can be one of `"NOT_SUPPORTED"`, `"SUPPORTED"`, `"TESTING"`. Default is `"SUPPORTED"`
  required final pulumi.Input<String> customSupportLevel,

  /// Name of the permission.
  required final pulumi.Input<String> name,

  /// Release stage of the permission.
  required final pulumi.Input<String> stage,

  /// Human readable title of the permission.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiDisabled': apiDisabled,
      'customSupportLevel': customSupportLevel,
      'name': name,
      'stage': stage,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiDisabled: pulumi.decodeInput(map['apiDisabled'], pulumi.decodeBool),
      customSupportLevel: pulumi.decodeInput(
        map['customSupportLevel'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
