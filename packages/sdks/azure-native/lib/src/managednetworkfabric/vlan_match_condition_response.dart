// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The vlan match conditions that need to be matched.
class const VlanMatchConditionResponse({
  /// List of inner vlans that need to be matched.
  final pulumi.Input<List<String>?>? innerVlans,

  /// List of vlan group names that need to be matched.
  final pulumi.Input<List<String>?>? vlanGroupNames,

  /// List of vlans that need to be matched.
  final pulumi.Input<List<String>?>? vlans,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'innerVlans': ?innerVlans,
      'vlanGroupNames': ?vlanGroupNames,
      'vlans': ?vlans,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      innerVlans: pulumi.decodeOptionalInput(
        map['innerVlans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vlanGroupNames: pulumi.decodeOptionalInput(
        map['vlanGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vlans: pulumi.decodeOptionalInput(
        map['vlans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
