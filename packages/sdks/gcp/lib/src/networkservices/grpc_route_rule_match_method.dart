// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GrpcRouteRuleMatchMethod({
  /// Specifies that matches are case sensitive. The default value is true.
  final pulumi.Input<bool?>? caseSensitive,

  /// Required. Name of the method to match against.
  required final pulumi.Input<String> grpcMethod,

  /// Required. Name of the service to match against.
  required final pulumi.Input<String> grpcService,

  /// Specifies how to match against the name. If not specified, a default value of "EXACT" is used.
  /// Default value is `EXACT`.
  /// Possible values are: `EXACT`, `REGULAR_EXPRESSION`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': ?caseSensitive,
      'grpcMethod': grpcMethod,
      'grpcService': grpcService,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      grpcMethod: pulumi.decodeInput(map['grpcMethod'], pulumi.decodeString),
      grpcService: pulumi.decodeInput(map['grpcService'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
