// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_authentication_profile_authentication_profile_args_doc}
/// The set of arguments for AuthenticationProfile.
/// {@endtemplate}
/// {@macro pulumi_redshift_authentication_profile_authentication_profile_args_doc}
class const AuthenticationProfileArgs({
  /// The content of the authentication profile in JSON format. The maximum length of the JSON string is determined by a quota for your account.
  required final pulumi.Input<String> authenticationProfileContent,

  /// The name of the authentication profile.
  required final pulumi.Input<String> authenticationProfileName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationProfileContent': authenticationProfileContent,
      'authenticationProfileName': authenticationProfileName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationProfileContent: pulumi.decodeInput(
        map['authenticationProfileContent'],
        pulumi.decodeString,
      ),
      authenticationProfileName: pulumi.decodeInput(
        map['authenticationProfileName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
