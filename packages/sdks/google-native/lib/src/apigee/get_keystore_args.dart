// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_keystore_args_doc}
/// Arguments for getKeystore.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_keystore_args_doc}
class const GetKeystoreArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> keystoreId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'keystoreId': keystoreId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      keystoreId: pulumi.decodeInput(map['keystoreId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
