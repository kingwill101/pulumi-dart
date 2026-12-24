// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_vlan_tag.dart';

class const DomainDevicesInterfaceVlan({
  /// Defines the tags associated with the VLAN configuration.
  final pulumi.Input<List<DomainDevicesInterfaceVlanTag>?>? tags,

  /// Indicates if the VLAN is set to trunk mode.
  final pulumi.Input<String?>? trunk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesInterfaceVlanTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesInterfaceVlanTag,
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
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesInterfaceVlanTag.fromMap,
        ),
      ),
      trunk: pulumi.decodeOptionalInput(map['trunk'], pulumi.decodeString),
    );
  }
}
