// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_path_response.dart';
import 'excluded_path_response.dart';
import 'full_text_index_path_response.dart';
import 'included_path_response.dart';
import 'spatial_spec_response.dart';
import 'vector_index_response.dart';

/// Cosmos DB indexing policy
class IndexingPolicyGremlinResourceGremlinGraphResponse {
  /// Indicates if the indexing policy is automatic
  final pulumi.Input<bool?>? automatic;

  /// List of composite path list
  final pulumi.Input<List<List<CompositePathResponse>>?>? compositeIndexes;

  /// List of paths to exclude from indexing
  final pulumi.Input<List<ExcludedPathResponse>?>? excludedPaths;

  /// List of paths to include in the full text indexing
  final pulumi.Input<List<FullTextIndexPathResponse>?>? fullTextIndexes;

  /// List of paths to include in the indexing
  final pulumi.Input<List<IncludedPathResponse>?>? includedPaths;

  /// Indicates the indexing mode.
  final pulumi.Input<String?>? indexingMode;

  /// List of spatial specifics
  final pulumi.Input<List<SpatialSpecResponse>?>? spatialIndexes;

  /// List of paths to include in the vector indexing
  final pulumi.Input<List<VectorIndexResponse>?>? vectorIndexes;

  /// Creates a new [IndexingPolicyGremlinResourceGremlinGraphResponse].
  /// [automatic] Indicates if the indexing policy is automatic
  /// [compositeIndexes] List of composite path list
  /// [excludedPaths] List of paths to exclude from indexing
  /// [fullTextIndexes] List of paths to include in the full text indexing
  /// [includedPaths] List of paths to include in the indexing
  /// [indexingMode] Indicates the indexing mode.
  /// [spatialIndexes] List of spatial specifics
  /// [vectorIndexes] List of paths to include in the vector indexing
  new({
    this.automatic,
    this.compositeIndexes,
    this.excludedPaths,
    this.fullTextIndexes,
    this.includedPaths,
    pulumi.Input<String?>? indexingMode,
    this.spatialIndexes,
    this.vectorIndexes,
  }) : indexingMode = indexingMode ?? pulumi.Input.fromValue('consistent');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic': ?automatic,
      'compositeIndexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<List<CompositePathResponse>>,
            List<List<Map<String, dynamic>>>
          >(
            compositeIndexes,
            (value) =>
                pulumi.Input.encodeList<
                  List<CompositePathResponse>,
                  List<Map<String, dynamic>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        CompositePathResponse,
                        Map<String, dynamic>
                      >(value, (value) => value.toMap()),
                ),
          ),
      'excludedPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExcludedPathResponse>,
            List<Map<String, dynamic>>
          >(
            excludedPaths,
            (value) =>
                pulumi.Input.encodeList<
                  ExcludedPathResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fullTextIndexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<FullTextIndexPathResponse>,
            List<Map<String, dynamic>>
          >(
            fullTextIndexes,
            (value) =>
                pulumi.Input.encodeList<
                  FullTextIndexPathResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<IncludedPathResponse>,
            List<Map<String, dynamic>>
          >(
            includedPaths,
            (value) =>
                pulumi.Input.encodeList<
                  IncludedPathResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'indexingMode': ?indexingMode,
      'spatialIndexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpatialSpecResponse>,
            List<Map<String, dynamic>>
          >(
            spatialIndexes,
            (value) =>
                pulumi.Input.encodeList<
                  SpatialSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vectorIndexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VectorIndexResponse>,
            List<Map<String, dynamic>>
          >(
            vectorIndexes,
            (value) =>
                pulumi.Input.encodeList<
                  VectorIndexResponse,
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
      compositeIndexes: pulumi.decodeOptionalInput(
        map['compositeIndexes'],
        (value) => pulumi.decodeList(
          value,
          (value) =>
              pulumi.decodeObjectList(value, CompositePathResponse.fromMap),
        ),
      ),
      excludedPaths: pulumi.decodeOptionalInput(
        map['excludedPaths'],
        (value) => pulumi.decodeObjectList(value, ExcludedPathResponse.fromMap),
      ),
      fullTextIndexes: pulumi.decodeOptionalInput(
        map['fullTextIndexes'],
        (value) =>
            pulumi.decodeObjectList(value, FullTextIndexPathResponse.fromMap),
      ),
      includedPaths: pulumi.decodeOptionalInput(
        map['includedPaths'],
        (value) => pulumi.decodeObjectList(value, IncludedPathResponse.fromMap),
      ),
      indexingMode: pulumi.decodeOptionalInput(
        map['indexingMode'],
        pulumi.decodeString,
      ),
      spatialIndexes: pulumi.decodeOptionalInput(
        map['spatialIndexes'],
        (value) => pulumi.decodeObjectList(value, SpatialSpecResponse.fromMap),
      ),
      vectorIndexes: pulumi.decodeOptionalInput(
        map['vectorIndexes'],
        (value) => pulumi.decodeObjectList(value, VectorIndexResponse.fromMap),
      ),
    );
  }
}
