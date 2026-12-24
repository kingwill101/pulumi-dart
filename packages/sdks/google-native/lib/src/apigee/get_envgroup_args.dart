// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_envgroup_args_doc}
/// Arguments for getEnvgroup.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_envgroup_args_doc}
class const GetEnvgroupArgs({
  required final pulumi.Input<String> envgroupId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envgroupId': envgroupId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envgroupId: pulumi.decodeInput(map['envgroupId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
