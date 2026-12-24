// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_sandboxes_template.dart';

class const ServiceTemplateSandboxes({
  /// Sandbox templates that can be launched through the `sandbox` CLI.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTemplateSandboxesTemplate>?>? templates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'templates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTemplateSandboxesTemplate>,
            List<Map<String, dynamic>>
          >(
            templates,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTemplateSandboxesTemplate,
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
          ServiceTemplateSandboxesTemplate.fromMap,
        ),
      ),
    );
  }
}
