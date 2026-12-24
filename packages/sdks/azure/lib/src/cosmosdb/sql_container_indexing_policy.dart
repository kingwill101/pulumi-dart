// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_container_indexing_policy_composite_index.dart';
import 'sql_container_indexing_policy_excluded_path.dart';
import 'sql_container_indexing_policy_included_path.dart';
import 'sql_container_indexing_policy_spatial_index.dart';

class const SqlContainerIndexingPolicy({
  /// One or more `compositeIndex` blocks as defined below.
  final pulumi.Input<List<SqlContainerIndexingPolicyCompositeIndex>?>?
  compositeIndices,

  /// One or more `excludedPath` blocks as defined below. Either `includedPath` or `excludedPath` must contain the `path` `/*`
  final pulumi.Input<List<SqlContainerIndexingPolicyExcludedPath>?>?
  excludedPaths,

  /// One or more `includedPath` blocks as defined below. Either `includedPath` or `excludedPath` must contain the `path` `/*`
  final pulumi.Input<List<SqlContainerIndexingPolicyIncludedPath>?>?
  includedPaths,

  /// Indicates the indexing mode. Possible values include: `consistent` and `none`. Defaults to `consistent`.
  final pulumi.Input<String?>? indexingMode,

  /// One or more `spatialIndex` blocks as defined below.
  final pulumi.Input<List<SqlContainerIndexingPolicySpatialIndex>?>?
  spatialIndices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compositeIndices':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlContainerIndexingPolicyCompositeIndex>,
            List<Map<String, dynamic>>
          >(
            compositeIndices,
            (value) =>
                pulumi.Input.encodeList<
                  SqlContainerIndexingPolicyCompositeIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlContainerIndexingPolicyExcludedPath>,
            List<Map<String, dynamic>>
          >(
            excludedPaths,
            (value) =>
                pulumi.Input.encodeList<
                  SqlContainerIndexingPolicyExcludedPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlContainerIndexingPolicyIncludedPath>,
            List<Map<String, dynamic>>
          >(
            includedPaths,
            (value) =>
                pulumi.Input.encodeList<
                  SqlContainerIndexingPolicyIncludedPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'indexingMode': ?indexingMode,
      'spatialIndices':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlContainerIndexingPolicySpatialIndex>,
            List<Map<String, dynamic>>
          >(
            spatialIndices,
            (value) =>
                pulumi.Input.encodeList<
                  SqlContainerIndexingPolicySpatialIndex,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compositeIndices: pulumi.decodeOptionalInput(
        map['compositeIndices'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlContainerIndexingPolicyCompositeIndex.fromMap,
        ),
      ),
      excludedPaths: pulumi.decodeOptionalInput(
        map['excludedPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlContainerIndexingPolicyExcludedPath.fromMap,
        ),
      ),
      includedPaths: pulumi.decodeOptionalInput(
        map['includedPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlContainerIndexingPolicyIncludedPath.fromMap,
        ),
      ),
      indexingMode: pulumi.decodeOptionalInput(
        map['indexingMode'],
        pulumi.decodeString,
      ),
      spatialIndices: pulumi.decodeOptionalInput(
        map['spatialIndices'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlContainerIndexingPolicySpatialIndex.fromMap,
        ),
      ),
    );
  }
}
