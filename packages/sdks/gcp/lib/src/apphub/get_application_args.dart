// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apphub_get_application_get_application_args_doc}
/// Arguments for getApplication.
/// {@endtemplate}
/// {@macro pulumi_apphub_get_application_get_application_args_doc}
class const GetApplicationArgs({
  required final pulumi.Input<String> applicationId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'location': location,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
