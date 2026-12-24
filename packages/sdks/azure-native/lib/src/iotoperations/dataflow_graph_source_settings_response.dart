// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataflowGraph source node settings.
class const DataflowGraphSourceSettingsResponse({
  /// Reference to the resource in Azure Device Registry where the data in the endpoint originates from.
  final pulumi.Input<String?>? assetRef,

  /// List of data sources.
  required final pulumi.Input<List<String>> dataSources,

  /// The endpoint reference for the source.
  required final pulumi.Input<String> endpointRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetRef': ?assetRef,
      'dataSources': dataSources,
      'endpointRef': endpointRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetRef: pulumi.decodeOptionalInput(
        map['assetRef'],
        pulumi.decodeString,
      ),
      dataSources: pulumi.decodeInput(
        map['dataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpointRef: pulumi.decodeInput(map['endpointRef'], pulumi.decodeString),
    );
  }
}
