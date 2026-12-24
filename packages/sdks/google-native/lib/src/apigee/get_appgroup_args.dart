// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_appgroup_args_doc}
/// Arguments for getAppgroup.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_appgroup_args_doc}
class const GetAppgroupArgs({
  required final pulumi.Input<String> appgroupId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appgroupId': appgroupId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appgroupId: pulumi.decodeInput(map['appgroupId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
