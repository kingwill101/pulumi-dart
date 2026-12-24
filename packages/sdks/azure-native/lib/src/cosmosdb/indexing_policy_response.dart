// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'excluded_path_response.dart';
import 'included_path_response.dart';

/// Cosmos DB indexing policy
class IndexingPolicyResponse {
  /// Indicates if the indexing policy is automatic
  final pulumi.Input<bool?>? automatic;

  /// List of paths to exclude from indexing
  final pulumi.Input<List<ExcludedPathResponse>?>? excludedPaths;

  /// List of paths to include in the indexing
  final pulumi.Input<List<IncludedPathResponse>?>? includedPaths;

  /// Indicates the indexing mode.
  final pulumi.Input<String?>? indexingMode;

  /// Creates a new [IndexingPolicyResponse].
  /// [automatic] Indicates if the indexing policy is automatic
  /// [excludedPaths] List of paths to exclude from indexing
  /// [includedPaths] List of paths to include in the indexing
  /// [indexingMode] Indicates the indexing mode.
  new({
    this.automatic,
    this.excludedPaths,
    this.includedPaths,
    pulumi.Input<String?>? indexingMode,
  }) : indexingMode = indexingMode ?? pulumi.Input.fromValue('Consistent');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic': ?automatic,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatic: pulumi.decodeOptionalInput(
        map['automatic'],
        pulumi.decodeBool,
      ),
      excludedPaths: pulumi.decodeOptionalInput(
        map['excludedPaths'],
        (value) => pulumi.decodeObjectList(value, ExcludedPathResponse.fromMap),
      ),
      includedPaths: pulumi.decodeOptionalInput(
        map['includedPaths'],
        (value) => pulumi.decodeObjectList(value, IncludedPathResponse.fromMap),
      ),
      indexingMode: pulumi.decodeOptionalInput(
        map['indexingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
