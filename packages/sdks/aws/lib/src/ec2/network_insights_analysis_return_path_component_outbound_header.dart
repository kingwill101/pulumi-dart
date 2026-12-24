// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_return_path_component_outbound_header_destination_port_range.dart';
import 'network_insights_analysis_return_path_component_outbound_header_source_port_range.dart';

class const NetworkInsightsAnalysisReturnPathComponentOutboundHeader({
  final pulumi.Input<List<String>?>? destinationAddresses,
  final pulumi.Input<
    List<
      NetworkInsightsAnalysisReturnPathComponentOutboundHeaderDestinationPortRange
    >?
  >?
  destinationPortRanges,
  final pulumi.Input<String?>? protocol,
  final pulumi.Input<List<String>?>? sourceAddresses,
  final pulumi.Input<
    List<
      NetworkInsightsAnalysisReturnPathComponentOutboundHeaderSourcePortRange
    >?
  >?
  sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddresses': ?destinationAddresses,
      'destinationPortRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkInsightsAnalysisReturnPathComponentOutboundHeaderDestinationPortRange
            >,
            List<Map<String, dynamic>>
          >(
            destinationPortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentOutboundHeaderDestinationPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': ?protocol,
      'sourceAddresses': ?sourceAddresses,
      'sourcePortRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkInsightsAnalysisReturnPathComponentOutboundHeaderSourcePortRange
            >,
            List<Map<String, dynamic>>
          >(
            sourcePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentOutboundHeaderSourcePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAddresses: pulumi.decodeOptionalInput(
        map['destinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPortRanges: pulumi.decodeOptionalInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentOutboundHeaderDestinationPortRange
              .fromMap,
        ),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePortRanges: pulumi.decodeOptionalInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentOutboundHeaderSourcePortRange
              .fromMap,
        ),
      ),
    );
  }
}
