// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_get_authorization_token_get_authorization_token_args_doc}
/// Arguments for getAuthorizationToken.
/// {@endtemplate}
/// {@macro pulumi_ecr_get_authorization_token_get_authorization_token_args_doc}
class const GetAuthorizationTokenArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS account ID of the ECR Repository. If not specified the default account is assumed.
  final pulumi.Input<String?>? registryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'registryId': ?registryId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
    );
  }
}
