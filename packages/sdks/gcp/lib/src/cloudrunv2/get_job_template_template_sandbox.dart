// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_sandbox_template.dart';

class const GetJobTemplateTemplateSandbox({
  /// Sandbox templates that can be launched through the 'sandbox' CLI.
  required final pulumi.Input<List<GetJobTemplateTemplateSandboxTemplate>>
  templates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'templates':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateSandboxTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateSandboxTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      templates: pulumi.decodeInput(
        map['templates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateSandboxTemplate.fromMap,
        ),
      ),
    );
  }
}
