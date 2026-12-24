// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_deidentify_template_args_doc}
/// Arguments for getDeidentifyTemplate.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_deidentify_template_args_doc}
class const GetDeidentifyTemplateArgs({
  required final pulumi.Input<String> deidentifyTemplateId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidentifyTemplateId': deidentifyTemplateId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidentifyTemplateId: pulumi.decodeInput(
        map['deidentifyTemplateId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
