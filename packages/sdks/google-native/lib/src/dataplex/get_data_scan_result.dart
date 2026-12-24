// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_result_response.dart';
import 'google_cloud_dataplex_v1_data_profile_spec_response.dart';
import 'google_cloud_dataplex_v1_data_quality_result_response.dart';
import 'google_cloud_dataplex_v1_data_quality_spec_response.dart';
import 'google_cloud_dataplex_v1_data_scan_execution_spec_response.dart';
import 'google_cloud_dataplex_v1_data_scan_execution_status_response.dart';
import 'google_cloud_dataplex_v1_data_source_response.dart';

/// Result data returned by getDataScan.
class const GetDataScanResult({
  /// The time when the scan was created.
  final String? createTime,

  /// The data source for DataScan.
  final GoogleCloudDataplexV1DataSourceResponse? data,

  /// The result of the data profile scan.
  final GoogleCloudDataplexV1DataProfileResultResponse? dataProfileResult,

  /// DataProfileScan related setting.
  final GoogleCloudDataplexV1DataProfileSpecResponse? dataProfileSpec,

  /// The result of the data quality scan.
  final GoogleCloudDataplexV1DataQualityResultResponse? dataQualityResult,

  /// DataQualityScan related setting.
  final GoogleCloudDataplexV1DataQualitySpecResponse? dataQualitySpec,

  /// Optional. Description of the scan. Must be between 1-1024 characters.
  final String? description,

  /// Optional. User friendly display name. Must be between 1-256 characters.
  final String? displayName,

  /// Optional. DataScan execution settings.If not specified, the fields in it will use their default values.
  final GoogleCloudDataplexV1DataScanExecutionSpecResponse? executionSpec,

  /// Status of the data scan execution.
  final GoogleCloudDataplexV1DataScanExecutionStatusResponse? executionStatus,

  /// Optional. User-defined labels for the scan.
  final Map<String, String>? labels,

  /// The relative resource name of the scan, of the form: projects/{project}/locations/{location_id}/dataScans/{datascan_id}, where project refers to a project_id or project_number and location_id refers to a GCP region.
  final String? name,

  /// Current state of the DataScan.
  final String? state,

  /// The type of DataScan.
  final String? type,

  /// System generated globally unique ID for the scan. This ID will be different if the scan is deleted and re-created with the same name.
  final String? uid,

  /// The time when the scan was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'data': ?data?.toMap(),
      'dataProfileResult': ?dataProfileResult?.toMap(),
      'dataProfileSpec': ?dataProfileSpec?.toMap(),
      'dataQualityResult': ?dataQualityResult?.toMap(),
      'dataQualitySpec': ?dataQualitySpec?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'executionSpec': ?executionSpec?.toMap(),
      'executionStatus': ?executionStatus?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      data: pulumi.decodeNullableObject(
        map['data'],
        GoogleCloudDataplexV1DataSourceResponse.fromMap,
      ),
      dataProfileResult: pulumi.decodeNullableObject(
        map['dataProfileResult'],
        GoogleCloudDataplexV1DataProfileResultResponse.fromMap,
      ),
      dataProfileSpec: pulumi.decodeNullableObject(
        map['dataProfileSpec'],
        GoogleCloudDataplexV1DataProfileSpecResponse.fromMap,
      ),
      dataQualityResult: pulumi.decodeNullableObject(
        map['dataQualityResult'],
        GoogleCloudDataplexV1DataQualityResultResponse.fromMap,
      ),
      dataQualitySpec: pulumi.decodeNullableObject(
        map['dataQualitySpec'],
        GoogleCloudDataplexV1DataQualitySpecResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      executionSpec: pulumi.decodeNullableObject(
        map['executionSpec'],
        GoogleCloudDataplexV1DataScanExecutionSpecResponse.fromMap,
      ),
      executionStatus: pulumi.decodeNullableObject(
        map['executionStatus'],
        GoogleCloudDataplexV1DataScanExecutionStatusResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
