// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_get_credentials_get_credentials_args_doc}
/// Arguments for getCredentials.
/// {@endtemplate}
/// {@macro pulumi_ecr_get_credentials_get_credentials_args_doc}
class const GetCredentialsArgs({
  required final pulumi.Input<String> registryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'registryId': registryId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryId: pulumi.decodeInput(map['registryId'], pulumi.decodeString),
    );
  }
}
