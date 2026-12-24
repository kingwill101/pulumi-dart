// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workmail_default_domain_default_domain_args_doc}
/// The set of arguments for DefaultDomain.
/// {@endtemplate}
/// {@macro pulumi_workmail_default_domain_default_domain_args_doc}
class const DefaultDomainArgs({
  /// Mail domain name to set as the default.
  required final pulumi.Input<String> domainName,

  /// Identifier of the WorkMail organization. Changing this forces a new resource.
  required final pulumi.Input<String> organizationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'organizationId': organizationId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
