// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_get_authorizers_get_authorizers_args_doc}
/// Arguments for getAuthorizers.
/// {@endtemplate}
/// {@macro pulumi_apigateway_get_authorizers_get_authorizers_args_doc}
class const GetAuthorizersArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the associated REST API.
  required final pulumi.Input<String> restApiId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'restApiId': restApiId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
    );
  }
}
