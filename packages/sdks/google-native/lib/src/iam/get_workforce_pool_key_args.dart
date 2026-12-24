// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_v1_get_workforce_pool_key_args_doc}
/// Arguments for getWorkforcePoolKey.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_get_workforce_pool_key_args_doc}
class const GetWorkforcePoolKeyArgs({
  required final pulumi.Input<String> keyId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> providerId,
  required final pulumi.Input<String> workforcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyId': keyId,
      'location': location,
      'providerId': providerId,
      'workforcePoolId': workforcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      workforcePoolId: pulumi.decodeInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
