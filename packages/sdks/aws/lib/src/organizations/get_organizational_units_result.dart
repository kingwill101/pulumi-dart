// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organizational_units_child.dart';

/// Result data returned by getOrganizationalUnits.
class const GetOrganizationalUnitsResult({
  /// List of child organizational units, which have the following attributes:
  final List<GetOrganizationalUnitsChild>? children,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'children': ?switch (children) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrganizationalUnitsChild,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'parentId': ?parentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      children: pulumi.decodeOptional(
        map['children'],
        (value) =>
            pulumi.decodeObjectList(value, GetOrganizationalUnitsChild.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
    );
  }
}
