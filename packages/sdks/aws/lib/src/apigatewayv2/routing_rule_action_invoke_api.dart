// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutingRuleActionInvokeApi({
  /// API identifier of the target API.
  required final pulumi.Input<String> apiId,

  /// Name of the target stage.
  required final pulumi.Input<String> stage,

  /// Whether to strip the base path when forwarding the request to the target API.
  final pulumi.Input<bool?>? stripBasePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'stage': stage,
      'stripBasePath': ?stripBasePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      stripBasePath: pulumi.decodeOptionalInput(
        map['stripBasePath'],
        pulumi.decodeBool,
      ),
    );
  }
}
