// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_source_response.dart';

/// Input source type for BigQuery Tables and Views.
class const GoogleCloudAiplatformV1beta1FeatureGroupBigQueryResponse({
  /// Immutable. The BigQuery source URI that points to either a BigQuery Table or View.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1BigQuerySourceResponse
  >
  bigQuerySource,

  /// Optional. Columns to construct entity_id / row keys. Currently only supports 1 entity_id_column. If not provided defaults to `entity_id`.
  required final pulumi.Input<List<String>> entityIdColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQuerySource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1BigQuerySourceResponse,
            Map<String, dynamic>
          >(bigQuerySource, (value) => value.toMap()),
      'entityIdColumns': entityIdColumns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQuerySource: pulumi.decodeObjectInput(
        map['bigQuerySource'],
        GoogleCloudAiplatformV1beta1BigQuerySourceResponse.fromMap,
      ),
      entityIdColumns: pulumi.decodeInput(
        map['entityIdColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
