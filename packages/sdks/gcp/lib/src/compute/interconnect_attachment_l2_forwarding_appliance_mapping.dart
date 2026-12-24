// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_l2_forwarding_appliance_mapping_inner_vlan_to_appliance_mapping.dart';

class const InterconnectAttachmentL2ForwardingApplianceMapping({
  /// The appliance IP address.
  final pulumi.Input<String?>? applianceIpAddress,

  /// Structure is documented below.
  final pulumi.Input<
    List<
      InterconnectAttachmentL2ForwardingApplianceMappingInnerVlanToApplianceMapping
    >?
  >?
  innerVlanToApplianceMappings,

  /// The name of this appliance mapping rule.
  final pulumi.Input<String?>? name,

  /// The VLAN tag.
  final pulumi.Input<String?>? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceIpAddress': ?applianceIpAddress,
      'innerVlanToApplianceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InterconnectAttachmentL2ForwardingApplianceMappingInnerVlanToApplianceMapping
            >,
            List<Map<String, dynamic>>
          >(
            innerVlanToApplianceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectAttachmentL2ForwardingApplianceMappingInnerVlanToApplianceMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceIpAddress: pulumi.decodeOptionalInput(
        map['applianceIpAddress'],
        pulumi.decodeString,
      ),
      innerVlanToApplianceMappings: pulumi.decodeOptionalInput(
        map['innerVlanToApplianceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectAttachmentL2ForwardingApplianceMappingInnerVlanToApplianceMapping
              .fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      vlanId: pulumi.decodeOptionalInput(map['vlanId'], pulumi.decodeString),
    );
  }
}
