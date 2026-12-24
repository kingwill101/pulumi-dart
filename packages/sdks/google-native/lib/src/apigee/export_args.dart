// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_date_range.dart';

/// {@template pulumi_apigee_v1_export_args_doc}
/// The set of arguments for Export.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_export_args_doc}
class const ExportArgs({
  /// Optional. Delimiter used in the CSV file, if `outputFormat` is set to `csv`. Defaults to the `,` (comma) character. Supported delimiter characters include comma (`,`), pipe (`|`), and tab (`\t`).
  final pulumi.Input<String?>? csvDelimiter,

  /// Name of the preconfigured datastore.
  required final pulumi.Input<String> datastoreName,

  /// Date range of the data to export.
  required final pulumi.Input<GoogleCloudApigeeV1DateRange> dateRange,

  /// Optional. Description of the export job.
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> environmentId,

  /// Display name of the export job.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Optional. Output format of the export. Valid values include: `csv` or `json`. Defaults to `json`. Note: Configure the delimiter for CSV output using the `csvDelimiter` property.
  final pulumi.Input<String?>? outputFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvDelimiter': ?csvDelimiter,
      'datastoreName': datastoreName,
      'dateRange':
          pulumi.Input.mapInputValue<
            GoogleCloudApigeeV1DateRange,
            Map<String, dynamic>
          >(dateRange, (value) => value.toMap()),
      'description': ?description,
      'environmentId': environmentId,
      'name': ?name,
      'organizationId': organizationId,
      'outputFormat': ?outputFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvDelimiter: pulumi.decodeOptionalInput(
        map['csvDelimiter'],
        pulumi.decodeString,
      ),
      datastoreName: pulumi.decodeInput(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      dateRange: pulumi.decodeObjectInput(
        map['dateRange'],
        GoogleCloudApigeeV1DateRange.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
