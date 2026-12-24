// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_export_data_query.dart';
import 'export_export_destination_configuration.dart';
import 'export_export_refresh_cadence.dart';

class const ExportExport({
  /// Data query for this specific data export. See the `dataQuery` block below.
  final pulumi.Input<List<ExportExportDataQuery>?>? dataQueries,

  /// Description for this specific data export.
  final pulumi.Input<String?>? description,

  /// Destination configuration for this specific data export. See the `destinationConfigurations` block below.
  final pulumi.Input<List<ExportExportDestinationConfiguration>?>?
  destinationConfigurations,
  final pulumi.Input<String?>? exportArn,

  /// Name of this specific data export.
  required final pulumi.Input<String> name,

  /// Cadence for Amazon Web Services to update the export in your S3 bucket. See the `refreshCadence` block below.
  final pulumi.Input<List<ExportExportRefreshCadence>?>? refreshCadences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExportExportDataQuery>,
            List<Map<String, dynamic>>
          >(
            dataQueries,
            (value) =>
                pulumi.Input.encodeList<
                  ExportExportDataQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'destinationConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExportExportDestinationConfiguration>,
            List<Map<String, dynamic>>
          >(
            destinationConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ExportExportDestinationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exportArn': ?exportArn,
      'name': name,
      'refreshCadences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExportExportRefreshCadence>,
            List<Map<String, dynamic>>
          >(
            refreshCadences,
            (value) =>
                pulumi.Input.encodeList<
                  ExportExportRefreshCadence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataQueries: pulumi.decodeOptionalInput(
        map['dataQueries'],
        (value) =>
            pulumi.decodeObjectList(value, ExportExportDataQuery.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationConfigurations: pulumi.decodeOptionalInput(
        map['destinationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExportExportDestinationConfiguration.fromMap,
        ),
      ),
      exportArn: pulumi.decodeOptionalInput(
        map['exportArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      refreshCadences: pulumi.decodeOptionalInput(
        map['refreshCadences'],
        (value) =>
            pulumi.decodeObjectList(value, ExportExportRefreshCadence.fromMap),
      ),
    );
  }
}
