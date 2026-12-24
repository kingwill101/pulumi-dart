// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scoping_answer.dart';

/// {@template pulumi_appcomplianceautomation_scoping_configuration_args_doc}
/// The set of arguments for ScopingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_scoping_configuration_args_doc}
class const ScopingConfigurationArgs({
  /// List of scoping question answers.
  final pulumi.Input<List<ScopingAnswer>?>? answers,

  /// Report Name.
  required final pulumi.Input<String> reportName,

  /// The scoping configuration of the specific report.
  final pulumi.Input<String?>? scopingConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'answers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScopingAnswer>,
            List<Map<String, dynamic>>
          >(
            answers,
            (value) =>
                pulumi.Input.encodeList<ScopingAnswer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'reportName': reportName,
      'scopingConfigurationName': ?scopingConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      answers: pulumi.decodeOptionalInput(
        map['answers'],
        (value) => pulumi.decodeObjectList(value, ScopingAnswer.fromMap),
      ),
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
      scopingConfigurationName: pulumi.decodeOptionalInput(
        map['scopingConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
