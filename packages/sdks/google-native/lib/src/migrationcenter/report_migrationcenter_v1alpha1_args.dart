// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_state_migrationcenter_v1alpha1.dart';
import 'report_type_migrationcenter_v1alpha1.dart';

/// {@template pulumi_migrationcenter_v1alpha1_report_migrationcenter_v1alpha1_args_doc}
/// The set of arguments for Report.
/// {@endtemplate}
/// {@macro pulumi_migrationcenter_v1alpha1_report_migrationcenter_v1alpha1_args_doc}
class const ReportMigrationcenterV1alpha1Args({
  /// Free-text description.
  final pulumi.Input<String?>? description,

  /// User-friendly display name. Maximum length is 63 characters.
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> reportConfigId,

  /// Required. User specified id for the report. It will become the last component of the report name. The id must be unique within the project, must conform with RFC-1034, is restricted to lower-cased letters, and has a maximum length of 63 characters. The id must match the regular expression: [a-z]([a-z0-9-]{0,61}[a-z0-9])?.
  required final pulumi.Input<String> reportId,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Report creation state.
  final pulumi.Input<ReportStateMigrationcenterV1alpha1?>? state,

  /// Report type.
  final pulumi.Input<ReportTypeMigrationcenterV1alpha1?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'project': ?project,
      'reportConfigId': reportConfigId,
      'reportId': reportId,
      'requestId': ?requestId,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ReportStateMigrationcenterV1alpha1,
            String
          >(state, (value) => value.wireValue),
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            ReportTypeMigrationcenterV1alpha1,
            String
          >(type, (value) => value.wireValue),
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reportConfigId: pulumi.decodeInput(
        map['reportConfigId'],
        pulumi.decodeString,
      ),
      reportId: pulumi.decodeInput(map['reportId'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ReportStateMigrationcenterV1alpha1.fromValue,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ReportTypeMigrationcenterV1alpha1.fromValue,
      ),
    );
  }
}
