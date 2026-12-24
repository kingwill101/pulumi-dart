// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ses_get_domain_identity_get_domain_identity_args_doc}
/// Arguments for getDomainIdentity.
/// {@endtemplate}
/// {@macro pulumi_ses_get_domain_identity_get_domain_identity_args_doc}
class const GetDomainIdentityArgs({
  /// Name of the domain.
  required final pulumi.Input<String> domain,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': domain, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
