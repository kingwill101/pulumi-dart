// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_restriction_response.dart';
import 'facet_options_response.dart';
import 'query_interpretation_config_response.dart';
import 'scoring_config_response.dart';
import 'sort_options_response.dart';
import 'source_config_response.dart';

/// Result data returned by getSearchApplication.
class const GetSearchApplicationResult({
  /// Retrictions applied to the configurations. The maximum number of elements is 10.
  final List<DataSourceRestrictionResponse>? dataSourceRestrictions,

  /// The default fields for returning facet results. The sources specified here also have been included in data_source_restrictions above.
  final List<FacetOptionsResponse>? defaultFacetOptions,

  /// The default options for sorting the search results
  final SortOptionsResponse? defaultSortOptions,

  /// Display name of the Search Application. The maximum length is 300 characters.
  final String? displayName,

  /// Indicates whether audit logging is on/off for requests made for the search application in query APIs.
  final bool? enableAuditLog,

  /// The name of the Search Application. Format: searchapplications/{application_id}.
  final String? name,

  /// IDs of the Long Running Operations (LROs) currently running for this schema. Output only field.
  final List<String>? operationIds,

  /// The default options for query interpretation
  final QueryInterpretationConfigResponse? queryInterpretationConfig,

  /// With each result we should return the URI for its thumbnail (when applicable)
  final bool? returnResultThumbnailUrls,

  /// Configuration for ranking results.
  final ScoringConfigResponse? scoringConfig,

  /// Configuration for a sources specified in data_source_restrictions.
  final List<SourceConfigResponse>? sourceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceRestrictions': ?switch (dataSourceRestrictions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DataSourceRestrictionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultFacetOptions': ?switch (defaultFacetOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FacetOptionsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'defaultSortOptions': ?defaultSortOptions?.toMap(),
      'displayName': ?displayName,
      'enableAuditLog': ?enableAuditLog,
      'name': ?name,
      'operationIds': ?operationIds,
      'queryInterpretationConfig': ?queryInterpretationConfig?.toMap(),
      'returnResultThumbnailUrls': ?returnResultThumbnailUrls,
      'scoringConfig': ?scoringConfig?.toMap(),
      'sourceConfig': ?switch (sourceConfig) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SourceConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceRestrictions: pulumi.decodeOptional(
        map['dataSourceRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSourceRestrictionResponse.fromMap,
        ),
      ),
      defaultFacetOptions: pulumi.decodeOptional(
        map['defaultFacetOptions'],
        (value) => pulumi.decodeObjectList(value, FacetOptionsResponse.fromMap),
      ),
      defaultSortOptions: pulumi.decodeNullableObject(
        map['defaultSortOptions'],
        SortOptionsResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableAuditLog: pulumi.decodeOptional(
        map['enableAuditLog'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operationIds: pulumi.decodeOptional(
        map['operationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryInterpretationConfig: pulumi.decodeNullableObject(
        map['queryInterpretationConfig'],
        QueryInterpretationConfigResponse.fromMap,
      ),
      returnResultThumbnailUrls: pulumi.decodeOptional(
        map['returnResultThumbnailUrls'],
        pulumi.decodeBool,
      ),
      scoringConfig: pulumi.decodeNullableObject(
        map['scoringConfig'],
        ScoringConfigResponse.fromMap,
      ),
      sourceConfig: pulumi.decodeOptional(
        map['sourceConfig'],
        (value) => pulumi.decodeObjectList(value, SourceConfigResponse.fromMap),
      ),
    );
  }
}
