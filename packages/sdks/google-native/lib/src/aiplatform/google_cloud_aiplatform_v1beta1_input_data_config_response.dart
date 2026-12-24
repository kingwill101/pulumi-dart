// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_big_query_destination_response.dart';
import 'google_cloud_aiplatform_v1beta1_filter_split_response.dart';
import 'google_cloud_aiplatform_v1beta1_fraction_split_response.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_destination_response.dart';
import 'google_cloud_aiplatform_v1beta1_predefined_split_response.dart';
import 'google_cloud_aiplatform_v1beta1_stratified_split_response.dart';
import 'google_cloud_aiplatform_v1beta1_timestamp_split_response.dart';

/// Specifies Vertex AI owned input data to be used for training, and possibly evaluating, the Model.
class const GoogleCloudAiplatformV1beta1InputDataConfigResponse({
  /// Applicable only to custom training with Datasets that have DataItems and Annotations. Cloud Storage URI that points to a YAML file describing the annotation schema. The schema is defined as an OpenAPI 3.0.2 [Schema Object](https://github.com/OAI/OpenAPI-Specification/blob/main/versions/3.0.2.md#schemaObject). The schema files that can be used here are found in gs://google-cloud-aiplatform/schema/dataset/annotation/ , note that the chosen schema must be consistent with metadata of the Dataset specified by dataset_id. Only Annotations that both match this schema and belong to DataItems not ignored by the split method are used in respectively training, validation or test role, depending on the role of the DataItem they are on. When used in conjunction with annotations_filter, the Annotations used for training are filtered by both annotations_filter and annotation_schema_uri.
  required final pulumi.Input<String> annotationSchemaUri,

  /// Applicable only to Datasets that have DataItems and Annotations. A filter on Annotations of the Dataset. Only Annotations that both match this filter and belong to DataItems not ignored by the split method are used in respectively training, validation or test role, depending on the role of the DataItem they are on (for the auto-assigned that role is decided by Vertex AI). A filter with same syntax as the one used in ListAnnotations may be used, but note here it filters across all Annotations of the Dataset, and not just within a single DataItem.
  required final pulumi.Input<String> annotationsFilter,

  /// Only applicable to custom training with tabular Dataset with BigQuery source. The BigQuery project location where the training data is to be written to. In the given project a new dataset is created with name `dataset___` where timestamp is in YYYY_MM_DDThh_mm_ss_sssZ format. All training input data is written into that dataset. In the dataset three tables are created, `training`, `validation` and `test`. * AIP_DATA_FORMAT = "bigquery". * AIP_TRAINING_DATA_URI = "bigquery_destination.dataset___.training" * AIP_VALIDATION_DATA_URI = "bigquery_destination.dataset___.validation" * AIP_TEST_DATA_URI = "bigquery_destination.dataset___.test"
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1BigQueryDestinationResponse
  >
  bigqueryDestination,

  /// The ID of the Dataset in the same Project and Location which data will be used to train the Model. The Dataset must use schema compatible with Model being trained, and what is compatible should be described in the used TrainingPipeline's training_task_definition. For tabular Datasets, all their data is exported to training, to pick and choose from.
  required final pulumi.Input<String> datasetId,

  /// Split based on the provided filters for each set.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1FilterSplitResponse>
  filterSplit,

  /// Split based on fractions defining the size of each set.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1FractionSplitResponse>
  fractionSplit,

  /// The Cloud Storage location where the training data is to be written to. In the given directory a new directory is created with name: `dataset---` where timestamp is in YYYY-MM-DDThh:mm:ss.sssZ ISO-8601 format. All training input data is written into that directory. The Vertex AI environment variables representing Cloud Storage data URIs are represented in the Cloud Storage wildcard format to support sharded data. e.g.: "gs://.../training-*.jsonl" * AIP_DATA_FORMAT = "jsonl" for non-tabular data, "csv" for tabular data * AIP_TRAINING_DATA_URI = "gcs_destination/dataset---/training-*.${AIP_DATA_FORMAT}" * AIP_VALIDATION_DATA_URI = "gcs_destination/dataset---/validation-*.${AIP_DATA_FORMAT}" * AIP_TEST_DATA_URI = "gcs_destination/dataset---/test-*.${AIP_DATA_FORMAT}"
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1GcsDestinationResponse
  >
  gcsDestination,

  /// Whether to persist the ML use assignment to data item system labels.
  required final pulumi.Input<bool> persistMlUseAssignment,

  /// Supported only for tabular Datasets. Split based on a predefined key.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PredefinedSplitResponse
  >
  predefinedSplit,

  /// Only applicable to Datasets that have SavedQueries. The ID of a SavedQuery (annotation set) under the Dataset specified by dataset_id used for filtering Annotations for training. Only Annotations that are associated with this SavedQuery are used in respectively training. When used in conjunction with annotations_filter, the Annotations used for training are filtered by both saved_query_id and annotations_filter. Only one of saved_query_id and annotation_schema_uri should be specified as both of them represent the same thing: problem type.
  required final pulumi.Input<String> savedQueryId,

  /// Supported only for tabular Datasets. Split based on the distribution of the specified column.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1StratifiedSplitResponse
  >
  stratifiedSplit,

  /// Supported only for tabular Datasets. Split based on the timestamp of the input data pieces.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1TimestampSplitResponse
  >
  timestampSplit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSchemaUri': annotationSchemaUri,
      'annotationsFilter': annotationsFilter,
      'bigqueryDestination':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1BigQueryDestinationResponse,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'datasetId': datasetId,
      'filterSplit':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FilterSplitResponse,
            Map<String, dynamic>
          >(filterSplit, (value) => value.toMap()),
      'fractionSplit':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1FractionSplitResponse,
            Map<String, dynamic>
          >(fractionSplit, (value) => value.toMap()),
      'gcsDestination':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsDestinationResponse,
            Map<String, dynamic>
          >(gcsDestination, (value) => value.toMap()),
      'persistMlUseAssignment': persistMlUseAssignment,
      'predefinedSplit':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PredefinedSplitResponse,
            Map<String, dynamic>
          >(predefinedSplit, (value) => value.toMap()),
      'savedQueryId': savedQueryId,
      'stratifiedSplit':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StratifiedSplitResponse,
            Map<String, dynamic>
          >(stratifiedSplit, (value) => value.toMap()),
      'timestampSplit':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1TimestampSplitResponse,
            Map<String, dynamic>
          >(timestampSplit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSchemaUri: pulumi.decodeInput(
        map['annotationSchemaUri'],
        pulumi.decodeString,
      ),
      annotationsFilter: pulumi.decodeInput(
        map['annotationsFilter'],
        pulumi.decodeString,
      ),
      bigqueryDestination: pulumi.decodeObjectInput(
        map['bigqueryDestination'],
        GoogleCloudAiplatformV1beta1BigQueryDestinationResponse.fromMap,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      filterSplit: pulumi.decodeObjectInput(
        map['filterSplit'],
        GoogleCloudAiplatformV1beta1FilterSplitResponse.fromMap,
      ),
      fractionSplit: pulumi.decodeObjectInput(
        map['fractionSplit'],
        GoogleCloudAiplatformV1beta1FractionSplitResponse.fromMap,
      ),
      gcsDestination: pulumi.decodeObjectInput(
        map['gcsDestination'],
        GoogleCloudAiplatformV1beta1GcsDestinationResponse.fromMap,
      ),
      persistMlUseAssignment: pulumi.decodeInput(
        map['persistMlUseAssignment'],
        pulumi.decodeBool,
      ),
      predefinedSplit: pulumi.decodeObjectInput(
        map['predefinedSplit'],
        GoogleCloudAiplatformV1beta1PredefinedSplitResponse.fromMap,
      ),
      savedQueryId: pulumi.decodeInput(
        map['savedQueryId'],
        pulumi.decodeString,
      ),
      stratifiedSplit: pulumi.decodeObjectInput(
        map['stratifiedSplit'],
        GoogleCloudAiplatformV1beta1StratifiedSplitResponse.fromMap,
      ),
      timestampSplit: pulumi.decodeObjectInput(
        map['timestampSplit'],
        GoogleCloudAiplatformV1beta1TimestampSplitResponse.fromMap,
      ),
    );
  }
}
