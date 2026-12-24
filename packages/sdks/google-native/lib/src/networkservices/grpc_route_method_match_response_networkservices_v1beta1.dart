// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a match against a method.
class const GrpcRouteMethodMatchResponseNetworkservicesV1beta1({
  /// Optional. Specifies that matches are case sensitive. The default value is true. case_sensitive must not be used with a type of REGULAR_EXPRESSION.
  required final pulumi.Input<bool> caseSensitive,

  /// Name of the method to match against. If unspecified, will match all methods.
  required final pulumi.Input<String> grpcMethod,

  /// Name of the service to match against. If unspecified, will match all services.
  required final pulumi.Input<String> grpcService,

  /// Optional. Specifies how to match against the name. If not specified, a default value of "EXACT" is used.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': caseSensitive,
      'grpcMethod': grpcMethod,
      'grpcService': grpcService,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      grpcMethod: pulumi.decodeInput(map['grpcMethod'], pulumi.decodeString),
      grpcService: pulumi.decodeInput(map['grpcService'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
