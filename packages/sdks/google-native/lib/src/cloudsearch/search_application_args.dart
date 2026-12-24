// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_restriction.dart';
import 'facet_options.dart';
import 'query_interpretation_config.dart';
import 'scoring_config.dart';
import 'sort_options.dart';
import 'source_config.dart';

/// {@template pulumi_cloudsearch_v1_search_application_args_doc}
/// The set of arguments for SearchApplication.
/// {@endtemplate}
/// {@macro pulumi_cloudsearch_v1_search_application_args_doc}
class const SearchApplicationArgs({
  /// Retrictions applied to the configurations. The maximum number of elements is 10.
  final pulumi.Input<List<DataSourceRestriction>?>? dataSourceRestrictions,

  /// The default fields for returning facet results. The sources specified here also have been included in data_source_restrictions above.
  final pulumi.Input<List<FacetOptions>?>? defaultFacetOptions,

  /// The default options for sorting the search results
  final pulumi.Input<SortOptions?>? defaultSortOptions,

  /// Display name of the Search Application. The maximum length is 300 characters.
  final pulumi.Input<String?>? displayName,

  /// Indicates whether audit logging is on/off for requests made for the search application in query APIs.
  final pulumi.Input<bool?>? enableAuditLog,

  /// The name of the Search Application. Format: searchapplications/{application_id}.
  final pulumi.Input<String?>? name,

  /// The default options for query interpretation
  final pulumi.Input<QueryInterpretationConfig?>? queryInterpretationConfig,

  /// With each result we should return the URI for its thumbnail (when applicable)
  final pulumi.Input<bool?>? returnResultThumbnailUrls,

  /// Configuration for ranking results.
  final pulumi.Input<ScoringConfig?>? scoringConfig,

  /// Configuration for a sources specified in data_source_restrictions.
  final pulumi.Input<List<SourceConfig>?>? sourceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSourceRestriction>,
            List<Map<String, dynamic>>
          >(
            dataSourceRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  DataSourceRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultFacetOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FacetOptions>,
            List<Map<String, dynamic>>
          >(
            defaultFacetOptions,
            (value) =>
                pulumi.Input.encodeList<FacetOptions, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultSortOptions':
          ?pulumi.Input.mapOptionalInputValue<
            SortOptions,
            Map<String, dynamic>
          >(defaultSortOptions, (value) => value.toMap()),
      'displayName': ?displayName,
      'enableAuditLog': ?enableAuditLog,
      'name': ?name,
      'queryInterpretationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            QueryInterpretationConfig,
            Map<String, dynamic>
          >(queryInterpretationConfig, (value) => value.toMap()),
      'returnResultThumbnailUrls': ?returnResultThumbnailUrls,
      'scoringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScoringConfig,
            Map<String, dynamic>
          >(scoringConfig, (value) => value.toMap()),
      'sourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            List<SourceConfig>,
            List<Map<String, dynamic>>
          >(
            sourceConfig,
            (value) =>
                pulumi.Input.encodeList<SourceConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceRestrictions: pulumi.decodeOptionalInput(
        map['dataSourceRestrictions'],
        (value) =>
            pulumi.decodeObjectList(value, DataSourceRestriction.fromMap),
      ),
      defaultFacetOptions: pulumi.decodeOptionalInput(
        map['defaultFacetOptions'],
        (value) => pulumi.decodeObjectList(value, FacetOptions.fromMap),
      ),
      defaultSortOptions: pulumi.decodeOptionalObjectInput(
        map['defaultSortOptions'],
        SortOptions.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableAuditLog: pulumi.decodeOptionalInput(
        map['enableAuditLog'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryInterpretationConfig: pulumi.decodeOptionalObjectInput(
        map['queryInterpretationConfig'],
        QueryInterpretationConfig.fromMap,
      ),
      returnResultThumbnailUrls: pulumi.decodeOptionalInput(
        map['returnResultThumbnailUrls'],
        pulumi.decodeBool,
      ),
      scoringConfig: pulumi.decodeOptionalObjectInput(
        map['scoringConfig'],
        ScoringConfig.fromMap,
      ),
      sourceConfig: pulumi.decodeOptionalInput(
        map['sourceConfig'],
        (value) => pulumi.decodeObjectList(value, SourceConfig.fromMap),
      ),
    );
  }
}
