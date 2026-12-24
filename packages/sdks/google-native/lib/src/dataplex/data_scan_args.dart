// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_spec.dart';
import 'google_cloud_dataplex_v1_data_quality_spec.dart';
import 'google_cloud_dataplex_v1_data_scan_execution_spec.dart';
import 'google_cloud_dataplex_v1_data_source.dart';

/// {@template pulumi_dataplex_v1_data_scan_args_doc}
/// The set of arguments for DataScan.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_data_scan_args_doc}
class const DataScanArgs({
  /// The data source for DataScan.
  required final pulumi.Input<GoogleCloudDataplexV1DataSource> data,

  /// DataProfileScan related setting.
  final pulumi.Input<GoogleCloudDataplexV1DataProfileSpec?>? dataProfileSpec,

  /// DataQualityScan related setting.
  final pulumi.Input<GoogleCloudDataplexV1DataQualitySpec?>? dataQualitySpec,

  /// Required. DataScan identifier. Must contain only lowercase letters, numbers and hyphens. Must start with a letter. Must end with a number or a letter. Must be between 1-63 characters. Must be unique within the customer project / location.
  required final pulumi.Input<String> dataScanId,

  /// Optional. Description of the scan. Must be between 1-1024 characters.
  final pulumi.Input<String?>? description,

  /// Optional. User friendly display name. Must be between 1-256 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. DataScan execution settings.If not specified, the fields in it will use their default values.
  final pulumi.Input<GoogleCloudDataplexV1DataScanExecutionSpec?>?
  executionSpec,

  /// Optional. User-defined labels for the scan.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataSource,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'dataProfileSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataProfileSpec,
            Map<String, dynamic>
          >(dataProfileSpec, (value) => value.toMap()),
      'dataQualitySpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataQualitySpec,
            Map<String, dynamic>
          >(dataQualitySpec, (value) => value.toMap()),
      'dataScanId': dataScanId,
      'description': ?description,
      'displayName': ?displayName,
      'executionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataScanExecutionSpec,
            Map<String, dynamic>
          >(executionSpec, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeObjectInput(
        map['data'],
        GoogleCloudDataplexV1DataSource.fromMap,
      ),
      dataProfileSpec: pulumi.decodeOptionalObjectInput(
        map['dataProfileSpec'],
        GoogleCloudDataplexV1DataProfileSpec.fromMap,
      ),
      dataQualitySpec: pulumi.decodeOptionalObjectInput(
        map['dataQualitySpec'],
        GoogleCloudDataplexV1DataQualitySpec.fromMap,
      ),
      dataScanId: pulumi.decodeInput(map['dataScanId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      executionSpec: pulumi.decodeOptionalObjectInput(
        map['executionSpec'],
        GoogleCloudDataplexV1DataScanExecutionSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
