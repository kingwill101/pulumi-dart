// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intake_vlan_attachment_response.dart';

/// Configuration parameters for a new network.
class const NetworkConfigResponse({
  /// Interconnect bandwidth. Set only when type is CLIENT.
  required final pulumi.Input<String> bandwidth,

  /// CIDR range of the network.
  required final pulumi.Input<String> cidr,

  /// The GCP service of the network. Available gcp_service are in https://cloud.google.com/bare-metal/docs/bms-planning.
  required final pulumi.Input<String> gcpService,

  /// The JumboFramesEnabled option for customer to set.
  required final pulumi.Input<bool> jumboFramesEnabled,

  /// The name of the network config.
  required final pulumi.Input<String> name,

  /// Service CIDR, if any.
  required final pulumi.Input<String> serviceCidr,

  /// The type of this network, either Client or Private.
  required final pulumi.Input<String> type,

  /// User note field, it can be used by customers to add additional information for the BMS Ops team .
  required final pulumi.Input<String> userNote,

  /// List of VLAN attachments. As of now there are always 2 attachments, but it is going to change in the future (multi vlan).
  required final pulumi.Input<List<IntakeVlanAttachmentResponse>>
  vlanAttachments,

  /// Whether the VLAN attachment pair is located in the same project.
  required final pulumi.Input<bool> vlanSameProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidth': bandwidth,
      'cidr': cidr,
      'gcpService': gcpService,
      'jumboFramesEnabled': jumboFramesEnabled,
      'name': name,
      'serviceCidr': serviceCidr,
      'type': type,
      'userNote': userNote,
      'vlanAttachments':
          pulumi.Input.mapInputValue<
            List<IntakeVlanAttachmentResponse>,
            List<Map<String, dynamic>>
          >(
            vlanAttachments,
            (value) =>
                pulumi.Input.encodeList<
                  IntakeVlanAttachmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vlanSameProject': vlanSameProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidth: pulumi.decodeInput(map['bandwidth'], pulumi.decodeString),
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      gcpService: pulumi.decodeInput(map['gcpService'], pulumi.decodeString),
      jumboFramesEnabled: pulumi.decodeInput(
        map['jumboFramesEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceCidr: pulumi.decodeInput(map['serviceCidr'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userNote: pulumi.decodeInput(map['userNote'], pulumi.decodeString),
      vlanAttachments: pulumi.decodeInput(
        map['vlanAttachments'],
        (value) => pulumi.decodeObjectList(
          value,
          IntakeVlanAttachmentResponse.fromMap,
        ),
      ),
      vlanSameProject: pulumi.decodeInput(
        map['vlanSameProject'],
        pulumi.decodeBool,
      ),
    );
  }
}
