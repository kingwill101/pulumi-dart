// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_organization_inspect_template_args_doc}
/// Arguments for getOrganizationInspectTemplate.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_organization_inspect_template_args_doc}
class const GetOrganizationInspectTemplateArgs({
  required final pulumi.Input<String> inspectTemplateId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inspectTemplateId': inspectTemplateId,
      'location': location,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inspectTemplateId: pulumi.decodeInput(
        map['inspectTemplateId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
