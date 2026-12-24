// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_get_medtech_service_get_medtech_service_args_doc}
/// Arguments for getMedtechService.
/// {@endtemplate}
/// {@macro pulumi_healthcare_get_medtech_service_get_medtech_service_args_doc}
class const GetMedtechServiceArgs({
  /// The name of the Healthcare Med Tech Service.
  required final pulumi.Input<String> name,

  /// The id of the Healthcare Workspace in which the Healthcare Med Tech Service exists.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'workspaceId': workspaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
