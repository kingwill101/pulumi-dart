// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_v1_get_service_account_args_doc}
/// Arguments for getServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_get_service_account_args_doc}
class const GetServiceAccountArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'serviceAccountId': serviceAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccountId: pulumi.decodeInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
