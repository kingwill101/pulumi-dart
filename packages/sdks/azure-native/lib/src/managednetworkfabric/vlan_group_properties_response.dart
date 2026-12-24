// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Vlan group properties.
class const VlanGroupPropertiesResponse({
  /// Vlan group name.
  final pulumi.Input<String?>? name,

  /// List of vlans.
  final pulumi.Input<List<String>?>? vlans,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'vlans': ?vlans};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      vlans: pulumi.decodeOptionalInput(
        map['vlans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
