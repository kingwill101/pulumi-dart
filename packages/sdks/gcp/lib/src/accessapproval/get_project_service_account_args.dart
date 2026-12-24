// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_accessapproval_get_project_service_account_get_project_service_account_args_doc}
/// Arguments for getProjectServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_accessapproval_get_project_service_account_get_project_service_account_args_doc}
class const GetProjectServiceAccountArgs({
  /// The project ID the service account was created for.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectId': projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
