// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReportPlanReportSetting({
  /// List of accounts a report covers.
  required final pulumi.Input<List<String>> accounts,

  /// ARNs of the frameworks a report covers.
  required final pulumi.Input<List<String>> frameworkArns,

  /// Number of frameworks a report covers.
  required final pulumi.Input<int> numberOfFrameworks,

  /// List of Organizational Units a report covers.
  required final pulumi.Input<List<String>> organizationUnits,

  /// List of regions a report covers.
  required final pulumi.Input<List<String>> regions,

  /// Report template for the report. Reports are built using a report template.
  required final pulumi.Input<String> reportTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': accounts,
      'frameworkArns': frameworkArns,
      'numberOfFrameworks': numberOfFrameworks,
      'organizationUnits': organizationUnits,
      'regions': regions,
      'reportTemplate': reportTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeInput(
        map['accounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      frameworkArns: pulumi.decodeInput(
        map['frameworkArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberOfFrameworks: pulumi.decodeInput(
        map['numberOfFrameworks'],
        pulumi.decodeInt,
      ),
      organizationUnits: pulumi.decodeInput(
        map['organizationUnits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regions: pulumi.decodeInput(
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
