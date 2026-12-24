// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_forward_path_component_outbound_header_destination_port_range.dart';
import 'get_network_insights_analysis_forward_path_component_outbound_header_source_port_range.dart';

class const GetNetworkInsightsAnalysisForwardPathComponentOutboundHeader({
  required final pulumi.Input<List<String>> destinationAddresses,
  required final pulumi.Input<
    List<
      GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderDestinationPortRange
    >
  >
  destinationPortRanges,
  required final pulumi.Input<String> protocol,
  required final pulumi.Input<List<String>> sourceAddresses,
  required final pulumi.Input<
    List<
      GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderSourcePortRange
    >
  >
  sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddresses': destinationAddresses,
      'destinationPortRanges':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderDestinationPortRange
            >,
            List<Map<String, dynamic>>
          >(
            destinationPortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderDestinationPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': protocol,
      'sourceAddresses': sourceAddresses,
      'sourcePortRanges':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderSourcePortRange
            >,
            List<Map<String, dynamic>>
          >(
            sourcePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderSourcePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAddresses: pulumi.decodeInput(
        map['destinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPortRanges: pulumi.decodeInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderDestinationPortRange
              .fromMap,
        ),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourceAddresses: pulumi.decodeInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePortRanges: pulumi.decodeInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentOutboundHeaderSourcePortRange
              .fromMap,
        ),
      ),
    );
  }
}
