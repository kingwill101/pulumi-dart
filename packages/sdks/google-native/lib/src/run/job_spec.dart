// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_template_spec.dart';

/// JobSpec describes how the job will look.
class const JobSpec({
  /// Optional. Describes the execution that will be created when running a job.
  final pulumi.Input<ExecutionTemplateSpec?>? template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionTemplateSpec,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        ExecutionTemplateSpec.fromMap,
      ),
    );
  }
}
