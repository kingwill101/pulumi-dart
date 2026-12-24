// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportPlanReportSetting({
  /// List of accounts a report covers.
  final pulumi.Input<List<String>?>? accounts,

  /// ARNs of the frameworks a report covers.
  final pulumi.Input<List<String>?>? frameworkArns,

  /// Number of frameworks a report covers.
  final pulumi.Input<int?>? numberOfFrameworks,

  /// List of Organizational Units a report covers.
  final pulumi.Input<List<String>?>? organizationUnits,

  /// List of regions a report covers.
  final pulumi.Input<List<String>?>? regions,

  /// Report template for the report. Reports are built using a report template. The report templates are: `RESOURCE_COMPLIANCE_REPORT` | `CONTROL_COMPLIANCE_REPORT` | `BACKUP_JOB_REPORT` | `COPY_JOB_REPORT` | `RESTORE_JOB_REPORT`.
  required final pulumi.Input<String> reportTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?accounts,
      'frameworkArns': ?frameworkArns,
      'numberOfFrameworks': ?numberOfFrameworks,
      'organizationUnits': ?organizationUnits,
      'regions': ?regions,
      'reportTemplate': reportTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptionalInput(
        map['accounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      frameworkArns: pulumi.decodeOptionalInput(
        map['frameworkArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberOfFrameworks: pulumi.decodeOptionalInput(
        map['numberOfFrameworks'],
        pulumi.decodeInt,
      ),
      organizationUnits: pulumi.decodeOptionalInput(
        map['organizationUnits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reportTemplate: pulumi.decodeInput(
        map['reportTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
