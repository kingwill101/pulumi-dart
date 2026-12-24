// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intake_vlan_attachment.dart';
import 'network_config_bandwidth.dart';
import 'network_config_service_cidr.dart';
import 'network_config_type.dart';

/// Configuration parameters for a new network.
class const NetworkConfig({
  /// Interconnect bandwidth. Set only when type is CLIENT.
  final pulumi.Input<NetworkConfigBandwidth?>? bandwidth,

  /// CIDR range of the network.
  final pulumi.Input<String?>? cidr,

  /// The GCP service of the network. Available gcp_service are in https://cloud.google.com/bare-metal/docs/bms-planning.
  final pulumi.Input<String?>? gcpService,

  /// A transient unique identifier to identify a volume within an ProvisioningConfig request.
  final pulumi.Input<String?>? id,

  /// The JumboFramesEnabled option for customer to set.
  final pulumi.Input<bool?>? jumboFramesEnabled,

  /// Service CIDR, if any.
  final pulumi.Input<NetworkConfigServiceCidr?>? serviceCidr,

  /// The type of this network, either Client or Private.
  final pulumi.Input<NetworkConfigType?>? type,

  /// User note field, it can be used by customers to add additional information for the BMS Ops team .
  final pulumi.Input<String?>? userNote,

  /// List of VLAN attachments. As of now there are always 2 attachments, but it is going to change in the future (multi vlan).
  final pulumi.Input<List<IntakeVlanAttachment>?>? vlanAttachments,

  /// Whether the VLAN attachment pair is located in the same project.
  final pulumi.Input<bool?>? vlanSameProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidth':
          ?pulumi.Input.mapOptionalInputValue<NetworkConfigBandwidth, String>(
            bandwidth,
            (value) => value.wireValue,
          ),
      'cidr': ?cidr,
      'gcpService': ?gcpService,
      'id': ?id,
      'jumboFramesEnabled': ?jumboFramesEnabled,
      'serviceCidr':
          ?pulumi.Input.mapOptionalInputValue<NetworkConfigServiceCidr, String>(
            serviceCidr,
            (value) => value.wireValue,
          ),
      'type': ?pulumi.Input.mapOptionalInputValue<NetworkConfigType, String>(
        type,
        (value) => value.wireValue,
      ),
      'userNote': ?userNote,
      'vlanAttachments':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntakeVlanAttachment>,
            List<Map<String, dynamic>>
          >(
            vlanAttachments,
            (value) =>
                pulumi.Input.encodeList<
                  IntakeVlanAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vlanSameProject': ?vlanSameProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidth: pulumi.decodeEnumOptionalInput(
        map['bandwidth'],
        NetworkConfigBandwidth.fromValue,
      ),
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      gcpService: pulumi.decodeOptionalInput(
        map['gcpService'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      jumboFramesEnabled: pulumi.decodeOptionalInput(
        map['jumboFramesEnabled'],
        pulumi.decodeBool,
      ),
      serviceCidr: pulumi.decodeEnumOptionalInput(
        map['serviceCidr'],
        NetworkConfigServiceCidr.fromValue,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        NetworkConfigType.fromValue,
      ),
      userNote: pulumi.decodeOptionalInput(
        map['userNote'],
        pulumi.decodeString,
      ),
      vlanAttachments: pulumi.decodeOptionalInput(
        map['vlanAttachments'],
        (value) => pulumi.decodeObjectList(value, IntakeVlanAttachment.fromMap),
      ),
      vlanSameProject: pulumi.decodeOptionalInput(
        map['vlanSameProject'],
        pulumi.decodeBool,
      ),
    );
  }
}
