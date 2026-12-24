// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_sandbox_template.dart';

class const GetServiceTemplateSandbox({
  /// Sandbox templates that can be launched through the 'sandbox' CLI.
  required final pulumi.Input<List<GetServiceTemplateSandboxTemplate>>
  templates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'templates':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSandboxTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSandboxTemplate,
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
          GetServiceTemplateSandboxTemplate.fromMap,
        ),
      ),
    );
  }
}
