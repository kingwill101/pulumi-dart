// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_organizational_unit_organizational_unit_args_doc}
/// The set of arguments for OrganizationalUnit.
/// {@endtemplate}
/// {@macro pulumi_organizations_organizational_unit_organizational_unit_args_doc}
class const OrganizationalUnitArgs({
  /// Name for the organizational unit
  final pulumi.Input<String?>? name,

  /// ID of the parent organizational unit, which may be the root
  required final pulumi.Input<String> parentId,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parentId': parentId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentId: pulumi.decodeInput(map['parentId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
