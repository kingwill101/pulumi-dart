// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gremlin_graph_index_policy_composite_index.dart';
import 'gremlin_graph_index_policy_spatial_index.dart';

class const GremlinGraphIndexPolicy({
  /// Indicates if the indexing policy is automatic. Defaults to `true`.
  final pulumi.Input<bool?>? automatic,

  /// One or more `compositeIndex` blocks as defined below.
  final pulumi.Input<List<GremlinGraphIndexPolicyCompositeIndex>?>?
  compositeIndices,

  /// List of paths to exclude from indexing. Required if `indexingMode` is `Consistent` or `Lazy`.
  final pulumi.Input<List<String>?>? excludedPaths,

  /// List of paths to include in the indexing. Required if `indexingMode` is `Consistent` or `Lazy`.
  final pulumi.Input<List<String>?>? includedPaths,

  /// Indicates the indexing mode. Possible values include: `Consistent`, `Lazy`, `None`.
  required final pulumi.Input<String> indexingMode,

  /// One or more `spatialIndex` blocks as defined below.
  final pulumi.Input<List<GremlinGraphIndexPolicySpatialIndex>?>?
  spatialIndices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic': ?automatic,
      'compositeIndices':
          ?pulumi.Input.mapOptionalInputValue<
            List<GremlinGraphIndexPolicyCompositeIndex>,
            List<Map<String, dynamic>>
          >(
            compositeIndices,
            (value) =>
                pulumi.Input.encodeList<
                  GremlinGraphIndexPolicyCompositeIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedPaths': ?excludedPaths,
      'includedPaths': ?includedPaths,
      'indexingMode': indexingMode,
      'spatialIndices':
          ?pulumi.Input.mapOptionalInputValue<
            List<GremlinGraphIndexPolicySpatialIndex>,
            List<Map<String, dynamic>>
          >(
            spatialIndices,
            (value) =>
                pulumi.Input.encodeList<
                  GremlinGraphIndexPolicySpatialIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatic: pulumi.decodeOptionalInput(
        map['automatic'],
        pulumi.decodeBool,
      ),
      compositeIndices: pulumi.decodeOptionalInput(
        map['compositeIndices'],
        (value) => pulumi.decodeObjectList(
          value,
          GremlinGraphIndexPolicyCompositeIndex.fromMap,
        ),
      ),
      excludedPaths: pulumi.decodeOptionalInput(
        map['excludedPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedPaths: pulumi.decodeOptionalInput(
        map['includedPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      indexingMode: pulumi.decodeInput(
        map['indexingMode'],
        pulumi.decodeString,
      ),
      spatialIndices: pulumi.decodeOptionalInput(
        map['spatialIndices'],
        (value) => pulumi.decodeObjectList(
          value,
          GremlinGraphIndexPolicySpatialIndex.fromMap,
        ),
      ),
    );
  }
}
