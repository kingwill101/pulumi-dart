// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_path_filter_at_source_destination_port_range.dart';
import 'get_network_insights_path_filter_at_source_source_port_range.dart';

class const GetNetworkInsightsPathFilterAtSource({
  required final pulumi.Input<String> destinationAddress,
  required final pulumi.Input<
    List<GetNetworkInsightsPathFilterAtSourceDestinationPortRange>
  >
  destinationPortRanges,
  required final pulumi.Input<String> sourceAddress,
  required final pulumi.Input<
    List<GetNetworkInsightsPathFilterAtSourceSourcePortRange>
  >
  sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddress': destinationAddress,
      'destinationPortRanges':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsPathFilterAtSourceDestinationPortRange>,
            List<Map<String, dynamic>>
          >(
            destinationPortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsPathFilterAtSourceDestinationPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceAddress': sourceAddress,
      'sourcePortRanges':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsPathFilterAtSourceSourcePortRange>,
            List<Map<String, dynamic>>
          >(
            sourcePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsPathFilterAtSourceSourcePortRange,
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
          GetNetworkInsightsPathFilterAtSourceDestinationPortRange.fromMap,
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
          GetNetworkInsightsPathFilterAtSourceSourcePortRange.fromMap,
        ),
      ),
    );
  }
}
