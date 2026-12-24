// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_export_ingestion_label.dart';

/// {@template pulumi_chronicle_data_export_data_export_args_doc}
/// The set of arguments for DataExport.
/// {@endtemplate}
/// {@macro pulumi_chronicle_data_export_data_export_args_doc}
class const DataExportArgs({
  /// Last, exclusive time from the range.
  required final pulumi.Input<String> endTime,

  /// Link to the destination Cloud Storage bucket.
  required final pulumi.Input<String> gcsBucket,

  /// The specific log types to include in the Data Export request.
  final pulumi.Input<List<String>?>? includeLogTypes,

  /// The ingestion labels used to filter the export.
  /// Structure is documented below.
  final pulumi.Input<List<DataExportIngestionLabel>?>? ingestionLabels,

  /// The unique identifier for the Chronicle instance.
  required final pulumi.Input<String> instance,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The namespaces used to filter the export.
  final pulumi.Input<List<String>?>? namespaces,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Start, inclusive time from the range.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'gcsBucket': gcsBucket,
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
      'instance': instance,
      'location': location,
      'namespaces': ?namespaces,
      'project': ?project,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      gcsBucket: pulumi.decodeInput(map['gcsBucket'], pulumi.decodeString),
      includeLogTypes: pulumi.decodeOptionalInput(
        map['includeLogTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ingestionLabels: pulumi.decodeOptionalInput(
        map['ingestionLabels'],
        (value) =>
            pulumi.decodeObjectList(value, DataExportIngestionLabel.fromMap),
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
