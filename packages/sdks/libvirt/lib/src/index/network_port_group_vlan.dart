// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_port_group_vlan_tag.dart';

class const NetworkPortGroupVlan({
  /// Configures a VLAN tag group for the specified network port group.
  final pulumi.Input<List<NetworkPortGroupVlanTag>?>? tags,

  /// Controls whether the VLAN tag allows trunking for the network port group.
  final pulumi.Input<String?>? trunk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkPortGroupVlanTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkPortGroupVlanTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trunk': ?trunk,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkPortGroupVlanTag.fromMap),
      ),
      trunk: pulumi.decodeOptionalInput(map['trunk'], pulumi.decodeString),
    );
  }
}
