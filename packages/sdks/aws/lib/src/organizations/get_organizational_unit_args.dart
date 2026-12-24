// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_organizational_unit_get_organizational_unit_args_doc}
/// Arguments for getOrganizationalUnit.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_organizational_unit_get_organizational_unit_args_doc}
class const GetOrganizationalUnitArgs({
  /// Name of the organizational unit
  required final pulumi.Input<String> name,

  /// Parent ID of the organizational unit.
  required final pulumi.Input<String> parentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'parentId': parentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parentId: pulumi.decodeInput(map['parentId'], pulumi.decodeString),
    );
  }
}
