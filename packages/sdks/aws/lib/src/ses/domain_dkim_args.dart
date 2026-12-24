// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ses_domain_dkim_domain_dkim_args_doc}
/// The set of arguments for DomainDkim.
/// {@endtemplate}
/// {@macro pulumi_ses_domain_dkim_domain_dkim_args_doc}
class const DomainDkimArgs({
  /// Verified domain name to generate DKIM tokens for.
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
