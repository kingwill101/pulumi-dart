// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_transfer_project_service_account_get_transfer_project_service_account_args_doc}
/// Arguments for getTransferProjectServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_storage_get_transfer_project_service_account_get_transfer_project_service_account_args_doc}
class const GetTransferProjectServiceAccountArgs({
  /// The project ID. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
