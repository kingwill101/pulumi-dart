// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cur_get_report_definition_get_report_definition_args_doc}
/// Arguments for getReportDefinition.
/// {@endtemplate}
/// {@macro pulumi_cur_get_report_definition_get_report_definition_args_doc}
class const GetReportDefinitionArgs({
  /// Name of the report definition to match.
  required final pulumi.Input<String> reportName,

  /// Map of key-value pairs assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'reportName': reportName, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
