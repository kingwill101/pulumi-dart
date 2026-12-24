// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_v1_get_key_args_doc}
/// Arguments for getKey.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_get_key_args_doc}
class const GetKeyArgs({
  required final pulumi.Input<String> keyId,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? publicKeyType,
  required final pulumi.Input<String> serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'project': ?project,
      'publicKeyType': ?publicKeyType,
      'serviceAccountId': serviceAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publicKeyType: pulumi.decodeOptionalInput(
        map['publicKeyType'],
        pulumi.decodeString,
      ),
      serviceAccountId: pulumi.decodeInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
