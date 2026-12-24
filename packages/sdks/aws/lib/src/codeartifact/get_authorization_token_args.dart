// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_codeartifact_get_authorization_token_get_authorization_token_args_doc}
/// Arguments for getAuthorizationToken.
/// {@endtemplate}
/// {@macro pulumi_codeartifact_get_authorization_token_get_authorization_token_args_doc}
class const GetAuthorizationTokenArgs({
  /// Name of the domain that is in scope for the generated authorization token.
  required final pulumi.Input<String> domain,

  /// Account number of the AWS account that owns the domain.
  final pulumi.Input<String?>? domainOwner,

  /// Time, in seconds, that the generated authorization token is valid. Valid values are `0` and between `900` and `43200`.
  final pulumi.Input<int?>? durationSeconds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'domainOwner': ?domainOwner,
      'durationSeconds': ?durationSeconds,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      domainOwner: pulumi.decodeOptionalInput(
        map['domainOwner'],
        pulumi.decodeString,
      ),
      durationSeconds: pulumi.decodeOptionalInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
