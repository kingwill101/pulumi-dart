// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_path_filter_at_destination_destination_port_range.dart';
import 'get_network_insights_path_filter_at_destination_source_port_range.dart';

class const GetNetworkInsightsPathFilterAtDestination({
  required final pulumi.Input<String> destinationAddress,
  required final pulumi.Input<
    List<GetNetworkInsightsPathFilterAtDestinationDestinationPortRange>
  >
  destinationPortRanges,
  required final pulumi.Input<String> sourceAddress,
  required final pulumi.Input<
    List<GetNetworkInsightsPathFilterAtDestinationSourcePortRange>
  >
  sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddress': destinationAddress,
      'destinationPortRanges':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsPathFilterAtDestinationDestinationPortRange>,
            List<Map<String, dynamic>>
          >(
            destinationPortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsPathFilterAtDestinationDestinationPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceAddress': sourceAddress,
      'sourcePortRanges':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsPathFilterAtDestinationSourcePortRange>,
            List<Map<String, dynamic>>
          >(
            sourcePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsPathFilterAtDestinationSourcePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAddress: pulumi.decodeInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      destinationPortRanges: pulumi.decodeInput(
        map['destinationPortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsPathFilterAtDestinationDestinationPortRange.fromMap,
        ),
      ),
      sourceAddress: pulumi.decodeInput(
        map['sourceAddress'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsPathFilterAtDestinationSourcePortRange.fromMap,
        ),
      ),
    );
  }
}
