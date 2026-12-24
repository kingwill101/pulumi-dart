// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_datasource_references_bq_table_reference_schema_field.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_datasource_references_bq_table_reference_schema_filter.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchema({
  /// Optional. A textual description of the explore's content and purpose.
  final pulumi.Input<String?>? description,

  /// Optional. Explore display name.
  final pulumi.Input<String?>? displayName,

  /// Optional. The fields in the schema.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaField
    >?
  >?
  fields,

  /// Optional. The filters on the datasource's underlying data.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaFilter
    >?
  >?
  filters,

  /// Optional. A list of alternative names or synonyms that can be used to refer to the explore.
  final pulumi.Input<List<String>?>? synonyms,

  /// Optional. A list of tags or keywords associated with the explore, used for categorization.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaField
            >,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaFilter
            >,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'synonyms': ?synonyms,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaField
              .fromMap,
        ),
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReferenceSchemaFilter
              .fromMap,
        ),
      ),
      synonyms: pulumi.decodeOptionalInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
