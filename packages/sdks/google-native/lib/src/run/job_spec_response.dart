// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_template_spec_response.dart';

/// JobSpec describes how the job will look.
class const JobSpecResponse({
  /// Optional. Describes the execution that will be created when running a job.
  required final pulumi.Input<ExecutionTemplateSpecResponse> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'template':
          pulumi.Input.mapInputValue<
            ExecutionTemplateSpecResponse,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      template: pulumi.decodeObjectInput(
        map['template'],
        ExecutionTemplateSpecResponse.fromMap,
      ),
    );
  }
}
