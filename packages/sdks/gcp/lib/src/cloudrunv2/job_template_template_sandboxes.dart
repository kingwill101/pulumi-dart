// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_template_sandboxes_template.dart';

class const JobTemplateTemplateSandboxes({
  /// Sandbox templates that can be launched through the `sandbox` CLI.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateSandboxesTemplate>?>? templates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'templates':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateSandboxesTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateSandboxesTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      templates: pulumi.decodeOptionalInput(
        map['templates'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateSandboxesTemplate.fromMap,
        ),
      ),
    );
  }
}
