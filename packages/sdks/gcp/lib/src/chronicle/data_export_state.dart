// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_export_data_export_status.dart';
import 'data_export_ingestion_label.dart';

/// Input properties used for looking up and filtering DataExport resources.
class const DataExportState({
  /// Timestamp indicating when the DataExport resource was created.
  final pulumi.Input<String?>? createTime,

  /// The unique identifier for the data export.
  final pulumi.Input<String?>? dataExportId,

  /// Status of the current export.
  /// Structure is documented below.
  final pulumi.Input<List<DataExportDataExportStatus>?>? dataExportStatuses,

  /// Last, exclusive time from the range.
  final pulumi.Input<String?>? endTime,

  /// The estimated export volume in bytes.
  final pulumi.Input<int?>? estimatedVolume,

  /// Actual volume of data exported.
  final pulumi.Input<int?>? exportedVolume,

  /// Link to the destination Cloud Storage bucket.
  final pulumi.Input<String?>? gcsBucket,

  /// The specific log types to include in the Data Export request.
  final pulumi.Input<List<String>?>? includeLogTypes,

  /// The ingestion labels used to filter the export.
  /// Structure is documented below.
  final pulumi.Input<List<DataExportIngestionLabel>?>? ingestionLabels,

  /// The unique identifier for the Chronicle instance.
  final pulumi.Input<String?>? instance,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The resource name of the data export.
  final pulumi.Input<String?>? name,

  /// The namespaces used to filter the export.
  final pulumi.Input<List<String>?>? namespaces,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Start, inclusive time from the range.
  final pulumi.Input<String?>? startTime,

  /// Timestamp indicating the last time the DataExport resource was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataExportId': ?dataExportId,
      'dataExportStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataExportDataExportStatus>,
            List<Map<String, dynamic>>
          >(
            dataExportStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  DataExportDataExportStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endTime': ?endTime,
      'estimatedVolume': ?estimatedVolume,
      'exportedVolume': ?exportedVolume,
      'gcsBucket': ?gcsBucket,
      'includeLogTypes': ?includeLogTypes,
      'ingestionLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataExportIngestionLabel>,
            List<Map<String, dynamic>>
          >(
            ingestionLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DataExportIngestionLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'namespaces': ?namespaces,
      'project': ?project,
      'startTime': ?startTime,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataExportId: pulumi.decodeOptionalInput(
        map['dataExportId'],
        pulumi.decodeString,
      ),
      dataExportStatuses: pulumi.decodeOptionalInput(
        map['dataExportStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, DataExportDataExportStatus.fromMap),
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      estimatedVolume: pulumi.decodeOptionalInput(
        map['estimatedVolume'],
        pulumi.decodeInt,
      ),
      exportedVolume: pulumi.decodeOptionalInput(
        map['exportedVolume'],
        pulumi.decodeInt,
      ),
      gcsBucket: pulumi.decodeOptionalInput(
        map['gcsBucket'],
        pulumi.decodeString,
      ),
      includeLogTypes: pulumi.decodeOptionalInput(
        map['includeLogTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ingestionLabels: pulumi.decodeOptionalInput(
        map['ingestionLabels'],
        (value) =>
            pulumi.decodeObjectList(value, DataExportIngestionLabel.fromMap),
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
