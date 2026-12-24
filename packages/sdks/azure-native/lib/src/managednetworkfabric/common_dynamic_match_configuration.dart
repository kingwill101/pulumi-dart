// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_group_properties.dart';
import 'port_group_properties.dart';
import 'vlan_group_properties.dart';

/// Dynamic match configuration object.
class const CommonDynamicMatchConfiguration({
  /// List of IP Groups.
  final pulumi.Input<List<IpGroupProperties>?>? ipGroups,

  /// List of the port groups.
  final pulumi.Input<List<PortGroupProperties>?>? portGroups,

  /// List of vlan groups.
  final pulumi.Input<List<VlanGroupProperties>?>? vlanGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpGroupProperties>,
            List<Map<String, dynamic>>
          >(
            ipGroups,
            (value) =>
                pulumi.Input.encodeList<
                  IpGroupProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortGroupProperties>,
            List<Map<String, dynamic>>
          >(
            portGroups,
            (value) =>
                pulumi.Input.encodeList<
                  PortGroupProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vlanGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<VlanGroupProperties>,
            List<Map<String, dynamic>>
          >(
            vlanGroups,
            (value) =>
                pulumi.Input.encodeList<
                  VlanGroupProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipGroups: pulumi.decodeOptionalInput(
        map['ipGroups'],
        (value) => pulumi.decodeObjectList(value, IpGroupProperties.fromMap),
      ),
      portGroups: pulumi.decodeOptionalInput(
        map['portGroups'],
        (value) => pulumi.decodeObjectList(value, PortGroupProperties.fromMap),
      ),
      vlanGroups: pulumi.decodeOptionalInput(
        map['vlanGroups'],
        (value) => pulumi.decodeObjectList(value, VlanGroupProperties.fromMap),
      ),
    );
  }
}
