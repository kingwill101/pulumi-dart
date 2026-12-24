// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessAiControlsMcpServerErrorDetails({
  /// Underlying error message
  final pulumi.Input<String?>? cause,

  /// True = MCP server returned an error. False = couldn't reach the server
  final pulumi.Input<bool?>? isUpstream,

  /// MCP protocol error code
  final pulumi.Input<double?>? mcpCode,

  /// Whether the error is transient and worth retrying
  final pulumi.Input<bool?>? retryable,

  /// HTTP status code from the server
  final pulumi.Input<double?>? statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cause': ?cause,
      'isUpstream': ?isUpstream,
      'mcpCode': ?mcpCode,
      'retryable': ?retryable,
      'statusCode': ?statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cause: pulumi.decodeOptionalInput(map['cause'], pulumi.decodeString),
      isUpstream: pulumi.decodeOptionalInput(
        map['isUpstream'],
        pulumi.decodeBool,
      ),
      mcpCode: pulumi.decodeOptionalInput(map['mcpCode'], pulumi.decodeNumber),
      retryable: pulumi.decodeOptionalInput(
        map['retryable'],
        pulumi.decodeBool,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeNumber,
      ),
    );
  }
}
