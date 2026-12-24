// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_parameter_validation_regex.dart';
import 'workflow_template_parameter_validation_values.dart';

class const WorkflowTemplateParameterValidation({
  /// Validation based on regular expressions.
  final pulumi.Input<WorkflowTemplateParameterValidationRegex?>? regex,

  /// Validation based on a list of allowed values.
  final pulumi.Input<WorkflowTemplateParameterValidationValues?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regex':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplateParameterValidationRegex,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplateParameterValidationValues,
            Map<String, dynamic>
          >(values, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeOptionalObjectInput(
        map['regex'],
        WorkflowTemplateParameterValidationRegex.fromMap,
      ),
      values: pulumi.decodeOptionalObjectInput(
        map['values'],
        WorkflowTemplateParameterValidationValues.fromMap,
      ),
    );
  }
}
