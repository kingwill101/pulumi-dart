// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_debug_session_args_doc}
/// The set of arguments for DebugSession.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_debug_session_args_doc}
class const DebugSessionArgs({
  required final pulumi.Input<String> apiId,

  /// Optional. The number of request to be traced. Min = 1, Max = 15, Default = 10.
  final pulumi.Input<int?>? count,
  required final pulumi.Input<String> environmentId,

  /// Optional. A conditional statement which is evaluated against the request message to determine if it should be traced. Syntax matches that of on API Proxy bundle flow Condition.
  final pulumi.Input<String?>? filter,

  /// A unique ID for this DebugSession.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> revisionId,

  /// Optional. The time in seconds after which this DebugSession should end. This value will override the value in query param, if both are provided.
  final pulumi.Input<String?>? timeout,

  /// Optional. The maximum number of bytes captured from the response payload. Min = 0, Max = 5120, Default = 5120.
  final pulumi.Input<int?>? tracesize,

  /// Optional. The length of time, in seconds, that this debug session is valid, starting from when it's received in the control plane. Min = 1, Max = 15, Default = 10.
  final pulumi.Input<int?>? validity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'count': ?count,
      'environmentId': environmentId,
      'filter': ?filter,
      'name': ?name,
      'organizationId': organizationId,
      'revisionId': revisionId,
      'timeout': ?timeout,
      'tracesize': ?tracesize,
      'validity': ?validity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      tracesize: pulumi.decodeOptionalInput(map['tracesize'], pulumi.decodeInt),
      validity: pulumi.decodeOptionalInput(map['validity'], pulumi.decodeInt),
    );
  }
}
