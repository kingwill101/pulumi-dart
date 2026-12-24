// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_group_properties_response.dart';
import 'port_group_properties_response.dart';
import 'vlan_group_properties_response.dart';

/// Dynamic match configuration object.
class const CommonDynamicMatchConfigurationResponse({
  /// List of IP Groups.
  final pulumi.Input<List<IpGroupPropertiesResponse>?>? ipGroups,

  /// List of the port groups.
  final pulumi.Input<List<PortGroupPropertiesResponse>?>? portGroups,

  /// List of vlan groups.
  final pulumi.Input<List<VlanGroupPropertiesResponse>?>? vlanGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpGroupPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            ipGroups,
            (value) =>
                pulumi.Input.encodeList<
                  IpGroupPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortGroupPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            portGroups,
            (value) =>
                pulumi.Input.encodeList<
                  PortGroupPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vlanGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<VlanGroupPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            vlanGroups,
            (value) =>
                pulumi.Input.encodeList<
                  VlanGroupPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipGroups: pulumi.decodeOptionalInput(
        map['ipGroups'],
        (value) =>
            pulumi.decodeObjectList(value, IpGroupPropertiesResponse.fromMap),
      ),
      portGroups: pulumi.decodeOptionalInput(
        map['portGroups'],
        (value) =>
            pulumi.decodeObjectList(value, PortGroupPropertiesResponse.fromMap),
      ),
      vlanGroups: pulumi.decodeOptionalInput(
        map['vlanGroups'],
        (value) =>
            pulumi.decodeObjectList(value, VlanGroupPropertiesResponse.fromMap),
      ),
    );
  }
}
