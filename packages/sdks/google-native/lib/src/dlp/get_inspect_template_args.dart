// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_inspect_template_args_doc}
/// Arguments for getInspectTemplate.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_inspect_template_args_doc}
class const GetInspectTemplateArgs({
  required final pulumi.Input<String> inspectTemplateId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inspectTemplateId': inspectTemplateId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inspectTemplateId: pulumi.decodeInput(
        map['inspectTemplateId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
