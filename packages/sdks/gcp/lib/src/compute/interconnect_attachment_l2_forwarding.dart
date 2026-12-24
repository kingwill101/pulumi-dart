// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_l2_forwarding_appliance_mapping.dart';
import 'interconnect_attachment_l2_forwarding_geneve_header.dart';

class const InterconnectAttachmentL2Forwarding({
  /// A map of VLAN tags to appliances and optional inner mapping rules.
  final pulumi.Input<List<InterconnectAttachmentL2ForwardingApplianceMapping>?>?
  applianceMappings,

  /// The default appliance IP address.
  final pulumi.Input<String?>? defaultApplianceIpAddress,

  /// GeneveHeader related configurations.
  final pulumi.Input<InterconnectAttachmentL2ForwardingGeneveHeader?>?
  geneveHeader,

  /// URL of the network to which this attachment belongs.
  final pulumi.Input<String?>? network,

  /// The tunnel endpoint IP address.
  final pulumi.Input<String?>? tunnelEndpointIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectAttachmentL2ForwardingApplianceMapping>,
            List<Map<String, dynamic>>
          >(
            applianceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectAttachmentL2ForwardingApplianceMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultApplianceIpAddress': ?defaultApplianceIpAddress,
      'geneveHeader':
          ?pulumi.Input.mapOptionalInputValue<
            InterconnectAttachmentL2ForwardingGeneveHeader,
            Map<String, dynamic>
          >(geneveHeader, (value) => value.toMap()),
      'network': ?network,
      'tunnelEndpointIpAddress': ?tunnelEndpointIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceMappings: pulumi.decodeOptionalInput(
        map['applianceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectAttachmentL2ForwardingApplianceMapping.fromMap,
        ),
      ),
      defaultApplianceIpAddress: pulumi.decodeOptionalInput(
        map['defaultApplianceIpAddress'],
        pulumi.decodeString,
      ),
      geneveHeader: pulumi.decodeOptionalObjectInput(
        map['geneveHeader'],
        InterconnectAttachmentL2ForwardingGeneveHeader.fromMap,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      tunnelEndpointIpAddress: pulumi.decodeOptionalInput(
        map['tunnelEndpointIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
