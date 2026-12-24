// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_spanner_v1_get_session_args_doc}
/// Arguments for getSession.
/// {@endtemplate}
/// {@macro pulumi_spanner_v1_get_session_args_doc}
class const GetSessionArgs({
  required final pulumi.Input<String> databaseId,
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sessionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'instanceId': instanceId,
      'project': ?project,
      'sessionId': sessionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sessionId: pulumi.decodeInput(map['sessionId'], pulumi.decodeString),
    );
  }
}
