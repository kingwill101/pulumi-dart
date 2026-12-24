// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_debug_session_args_doc}
/// Arguments for getDebugSession.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_debug_session_args_doc}
class const GetDebugSessionArgs({
  required final pulumi.Input<String> apiId,
  required final pulumi.Input<String> debugsessionId,
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'debugsessionId': debugsessionId,
      'environmentId': environmentId,
      'organizationId': organizationId,
      'revisionId': revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      debugsessionId: pulumi.decodeInput(
        map['debugsessionId'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
    );
  }
}
