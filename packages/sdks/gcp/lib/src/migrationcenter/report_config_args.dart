// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_config_group_preferenceset_assignment.dart';

/// {@template pulumi_migrationcenter_report_config_report_config_args_doc}
/// The set of arguments for ReportConfig.
/// {@endtemplate}
/// {@macro pulumi_migrationcenter_report_config_report_config_args_doc}
class const ReportConfigArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Free-text description.
  final pulumi.Input<String?>? description,

  /// User-friendly display name. Maximum length is 63 characters.
  final pulumi.Input<String?>? displayName,

  /// Collection of combinations of groups and preference sets.
  /// Structure is documented below.
  required final pulumi.Input<List<ReportConfigGroupPreferencesetAssignment>>
  groupPreferencesetAssignments,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// User specified ID for the report config. It will become the last component
  /// of the report config name. The ID must be unique within the project, must
  /// conform with RFC-1034, is restricted to lower-cased letters, and has a
  /// maximum length of 63 characters. The ID must match the regular expression:
  /// a-z?.
  required final pulumi.Input<String> reportConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'groupPreferencesetAssignments':
          pulumi.Input.mapInputValue<
            List<ReportConfigGroupPreferencesetAssignment>,
            List<Map<String, dynamic>>
          >(
            groupPreferencesetAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigGroupPreferencesetAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': location,
      'project': ?project,
      'reportConfigId': reportConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupPreferencesetAssignments: pulumi.decodeInput(
        map['groupPreferencesetAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportConfigGroupPreferencesetAssignment.fromMap,
        ),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reportConfigId: pulumi.decodeInput(
        map['reportConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
