// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_path_filter_at_source_destination_port_range.dart';
import 'network_insights_path_filter_at_source_source_port_range.dart';

class const NetworkInsightsPathFilterAtSource({
  /// The destination IPv4 address.
  final pulumi.Input<String?>? destinationAddress,

  /// The destination port range. See below for details.
  final pulumi.Input<NetworkInsightsPathFilterAtSourceDestinationPortRange?>?
  destinationPortRange,

  /// IP address of the source resource.
  final pulumi.Input<String?>? sourceAddress,

  /// The source port range. See below for details.
  final pulumi.Input<NetworkInsightsPathFilterAtSourceSourcePortRange?>?
  sourcePortRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddress': ?destinationAddress,
      'destinationPortRange':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsPathFilterAtSourceDestinationPortRange,
            Map<String, dynamic>
          >(destinationPortRange, (value) => value.toMap()),
      'sourceAddress': ?sourceAddress,
      'sourcePortRange':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsPathFilterAtSourceSourcePortRange,
            Map<String, dynamic>
          >(sourcePortRange, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAddress: pulumi.decodeOptionalInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      destinationPortRange: pulumi.decodeOptionalObjectInput(
        map['destinationPortRange'],
        NetworkInsightsPathFilterAtSourceDestinationPortRange.fromMap,
      ),
      sourceAddress: pulumi.decodeOptionalInput(
        map['sourceAddress'],
        pulumi.decodeString,
      ),
      sourcePortRange: pulumi.decodeOptionalObjectInput(
        map['sourcePortRange'],
        NetworkInsightsPathFilterAtSourceSourcePortRange.fromMap,
      ),
    );
  }
}
