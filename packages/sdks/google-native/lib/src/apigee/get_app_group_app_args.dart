// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_app_group_app_args_doc}
/// Arguments for getAppGroupApp.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_app_group_app_args_doc}
class const GetAppGroupAppArgs({
  required final pulumi.Input<String> appId,
  required final pulumi.Input<String> appgroupId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'appgroupId': appgroupId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      appgroupId: pulumi.decodeInput(map['appgroupId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
