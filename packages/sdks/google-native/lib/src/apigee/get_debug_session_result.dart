// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDebugSession.
class const GetDebugSessionResult({
  /// Optional. The number of request to be traced. Min = 1, Max = 15, Default = 10.
  final int? count,

  /// The first transaction creation timestamp, recorded by UAP.
  final String? createTime,

  /// Optional. A conditional statement which is evaluated against the request message to determine if it should be traced. Syntax matches that of on API Proxy bundle flow Condition.
  final String? filter,

  /// A unique ID for this DebugSession.
  final String? name,

  /// Optional. The time in seconds after which this DebugSession should end. This value will override the value in query param, if both are provided.
  final String? timeout,

  /// Optional. The maximum number of bytes captured from the response payload. Min = 0, Max = 5120, Default = 5120.
  final int? tracesize,

  /// Optional. The length of time, in seconds, that this debug session is valid, starting from when it's received in the control plane. Min = 1, Max = 15, Default = 10.
  final int? validity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'createTime': ?createTime,
      'filter': ?filter,
      'name': ?name,
      'timeout': ?timeout,
      'tracesize': ?tracesize,
      'validity': ?validity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptional(map['count'], pulumi.decodeInt),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeString),
      tracesize: pulumi.decodeOptional(map['tracesize'], pulumi.decodeInt),
      validity: pulumi.decodeOptional(map['validity'], pulumi.decodeInt),
    );
  }
}
