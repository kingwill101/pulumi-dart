// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_codeartifact_domain_permissions_domain_permissions_args_doc}
/// The set of arguments for DomainPermissions.
/// {@endtemplate}
/// {@macro pulumi_codeartifact_domain_permissions_domain_permissions_args_doc}
class const DomainPermissionsArgs({
  /// The name of the domain on which to set the resource policy.
  required final pulumi.Input<String> domain,

  /// The account number of the AWS account that owns the domain.
  final pulumi.Input<String?>? domainOwner,

  /// A JSON policy string to be set as the access control resource policy on the provided domain.
  final pulumi.Input<String?>? policyDocument,

  /// The current revision of the resource policy to be set. This revision is used for optimistic locking, which prevents others from overwriting your changes to the domain's resource policy.
  final pulumi.Input<String?>? policyRevision,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'domainOwner': ?domainOwner,
      'policyDocument': ?policyDocument,
      'policyRevision': ?policyRevision,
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
      policyDocument: pulumi.decodeOptionalInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
      policyRevision: pulumi.decodeOptionalInput(
        map['policyRevision'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
