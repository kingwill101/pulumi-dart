// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_get_scoping_configuration_args_doc}
/// Arguments for getScopingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_get_scoping_configuration_args_doc}
class const GetScopingConfigurationArgs({
  /// Report Name.
  required final pulumi.Input<String> reportName,

  /// The scoping configuration of the specific report.
  required final pulumi.Input<String> scopingConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reportName': reportName,
      'scopingConfigurationName': scopingConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
      scopingConfigurationName: pulumi.decodeInput(
        map['scopingConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
