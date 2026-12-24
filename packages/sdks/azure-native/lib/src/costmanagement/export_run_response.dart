// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_export_properties_response.dart';
import 'error_details_response.dart';

/// An export run.
class const ExportRunResponse({
  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final pulumi.Input<String?>? eTag,

  /// The details of any error.
  final pulumi.Input<ErrorDetailsResponse?>? error,

  /// The type of the export run.
  final pulumi.Input<String?>? executionType,

  /// The name of the exported file.
  final pulumi.Input<String?>? fileName,

  /// Resource Id.
  required final pulumi.Input<String> id,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The time when the export run finished.
  final pulumi.Input<String?>? processingEndTime,

  /// The time when export was picked up to be run.
  final pulumi.Input<String?>? processingStartTime,

  /// The export settings that were in effect for this run.
  final pulumi.Input<CommonExportPropertiesResponse?>? runSettings,

  /// The last known status of the export run.
  final pulumi.Input<String?>? status,

  /// The identifier for the entity that triggered the export. For on-demand runs it is the user email. For scheduled runs it is 'System'.
  final pulumi.Input<String?>? submittedBy,

  /// The time when export was queued to be run.
  final pulumi.Input<String?>? submittedTime,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailsResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'executionType': ?executionType,
      'fileName': ?fileName,
      'id': id,
      'name': name,
      'processingEndTime': ?processingEndTime,
      'processingStartTime': ?processingStartTime,
      'runSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CommonExportPropertiesResponse,
            Map<String, dynamic>
          >(runSettings, (value) => value.toMap()),
      'status': ?status,
      'submittedBy': ?submittedBy,
      'submittedTime': ?submittedTime,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorDetailsResponse.fromMap,
      ),
      executionType: pulumi.decodeOptionalInput(
        map['executionType'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      processingEndTime: pulumi.decodeOptionalInput(
        map['processingEndTime'],
        pulumi.decodeString,
      ),
      processingStartTime: pulumi.decodeOptionalInput(
        map['processingStartTime'],
        pulumi.decodeString,
      ),
      runSettings: pulumi.decodeOptionalObjectInput(
        map['runSettings'],
        CommonExportPropertiesResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      submittedBy: pulumi.decodeOptionalInput(
        map['submittedBy'],
        pulumi.decodeString,
      ),
      submittedTime: pulumi.decodeOptionalInput(
        map['submittedTime'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
