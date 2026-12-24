// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organizational_unit_descendant_organizational_units_children.dart';

/// Result data returned by getOrganizationalUnitDescendantOrganizationalUnits.
class const GetOrganizationalUnitDescendantOrganizationalUnitsResult({
  /// List of child organizational units, which have the following attributes:
  final List<GetOrganizationalUnitDescendantOrganizationalUnitsChildren>?
  childrens,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childrens': ?switch (childrens) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrganizationalUnitDescendantOrganizationalUnitsChildren,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'parentId': ?parentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childrens: pulumi.decodeOptional(
        map['childrens'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationalUnitDescendantOrganizationalUnitsChildren.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
    );
  }
}
