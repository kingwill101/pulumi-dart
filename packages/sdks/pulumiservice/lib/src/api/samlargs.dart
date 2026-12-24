// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_auth_samlargs_doc}
/// The set of arguments for SAML.
/// {@endtemplate}
/// {@macro pulumi_api_auth_samlargs_doc}
class const SAMLArgs({
  /// The new IDP SSO descriptor XML for the SAML configuration.
  final pulumi.Input<String?>? newIdpSsoDescriptor,

  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newIdpSsoDescriptor': ?newIdpSsoDescriptor,
      'orgName': orgName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newIdpSsoDescriptor: pulumi.decodeOptionalInput(
        map['newIdpSsoDescriptor'],
        pulumi.decodeString,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}
