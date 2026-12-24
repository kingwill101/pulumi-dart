// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_developer_app_key_args_doc}
/// Arguments for getDeveloperAppKey.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_developer_app_key_args_doc}
class const GetDeveloperAppKeyArgs({
  required final pulumi.Input<String> appId,
  required final pulumi.Input<String> developerId,
  required final pulumi.Input<String> keyId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'developerId': developerId,
      'keyId': keyId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      developerId: pulumi.decodeInput(map['developerId'], pulumi.decodeString),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
