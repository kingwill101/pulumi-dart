// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_host_query_args_doc}
/// Arguments for getHostQuery.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_host_query_args_doc}
class const GetHostQueryArgs({
  required final pulumi.Input<String> hostQueryId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostQueryId': hostQueryId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostQueryId: pulumi.decodeInput(map['hostQueryId'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
