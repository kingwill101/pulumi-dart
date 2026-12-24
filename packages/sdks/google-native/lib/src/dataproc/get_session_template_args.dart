// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_v1_get_session_template_args_doc}
/// Arguments for getSessionTemplate.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_get_session_template_args_doc}
class const GetSessionTemplateArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sessionTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'sessionTemplateId': sessionTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sessionTemplateId: pulumi.decodeInput(
        map['sessionTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
