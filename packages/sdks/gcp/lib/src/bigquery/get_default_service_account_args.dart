// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigquery_get_default_service_account_get_default_service_account_args_doc}
/// Arguments for getDefaultServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_bigquery_get_default_service_account_get_default_service_account_args_doc}
class const GetDefaultServiceAccountArgs({
  /// The project the unique service account was created for. If it is not provided, the provider project is used.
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
