// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_return_path_component_inbound_header_destination_port_range.dart';
import 'get_network_insights_analysis_return_path_component_inbound_header_source_port_range.dart';

class const GetNetworkInsightsAnalysisReturnPathComponentInboundHeader({
  required final pulumi.Input<List<String>> destinationAddresses,
  required final pulumi.Input<
    List<
      GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderDestinationPortRange
    >
  >
  destinationPortRanges,
  required final pulumi.Input<String> protocol,
  required final pulumi.Input<List<String>> sourceAddresses,
  required final pulumi.Input<
    List<
      GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderSourcePortRange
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
              GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderDestinationPortRange
            >,
            List<Map<String, dynamic>>
          >(
            destinationPortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderDestinationPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': protocol,
      'sourceAddresses': sourceAddresses,
      'sourcePortRanges':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderSourcePortRange
            >,
            List<Map<String, dynamic>>
          >(
            sourcePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderSourcePortRange,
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
          GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderDestinationPortRange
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
          GetNetworkInsightsAnalysisReturnPathComponentInboundHeaderSourcePortRange
              .fromMap,
        ),
      ),
    );
  }
}
