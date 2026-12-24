// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'outbound_connection_connection_properties_cross_cluster_search.dart';

class const OutboundConnectionConnectionProperties({
  /// Configuration block for cross cluster search.
  final pulumi.Input<OutboundConnectionConnectionPropertiesCrossClusterSearch?>?
  crossClusterSearch,

  /// Endpoint of the remote domain, is only set when `connectionMode` is `VPC_ENDPOINT` and `acceptConnection` is `TRUE`.
  final pulumi.Input<String?>? endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossClusterSearch':
          ?pulumi.Input.mapOptionalInputValue<
            OutboundConnectionConnectionPropertiesCrossClusterSearch,
            Map<String, dynamic>
          >(crossClusterSearch, (value) => value.toMap()),
      'endpoint': ?endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossClusterSearch: pulumi.decodeOptionalObjectInput(
        map['crossClusterSearch'],
        OutboundConnectionConnectionPropertiesCrossClusterSearch.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
