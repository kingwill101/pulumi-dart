// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessAiControlsMcpPortalsResultServerErrorDetails({
  /// Underlying error message
  required final pulumi.Input<String> cause,

  /// True = MCP server returned an error. False = couldn't reach the server
  required final pulumi.Input<bool> isUpstream,

  /// MCP protocol error code
  required final pulumi.Input<double> mcpCode,

  /// Whether the error is transient and worth retrying
  required final pulumi.Input<bool> retryable,

  /// HTTP status code from the server
  required final pulumi.Input<double> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cause': cause,
      'isUpstream': isUpstream,
      'mcpCode': mcpCode,
      'retryable': retryable,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cause: pulumi.decodeInput(map['cause'], pulumi.decodeString),
      isUpstream: pulumi.decodeInput(map['isUpstream'], pulumi.decodeBool),
      mcpCode: pulumi.decodeInput(map['mcpCode'], pulumi.decodeNumber),
      retryable: pulumi.decodeInput(map['retryable'], pulumi.decodeBool),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeNumber),
    );
  }
}
