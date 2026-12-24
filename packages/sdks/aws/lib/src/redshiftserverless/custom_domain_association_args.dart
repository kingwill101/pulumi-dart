// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshiftserverless_custom_domain_association_custom_domain_association_args_doc}
/// The set of arguments for CustomDomainAssociation.
/// {@endtemplate}
/// {@macro pulumi_redshiftserverless_custom_domain_association_custom_domain_association_args_doc}
class const CustomDomainAssociationArgs({
  /// ARN of the certificate for the custom domain association.
  required final pulumi.Input<String> customDomainCertificateArn,

  /// Custom domain to associate with the workgroup.
  required final pulumi.Input<String> customDomainName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the workgroup.
  required final pulumi.Input<String> workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomainCertificateArn': customDomainCertificateArn,
      'customDomainName': customDomainName,
      'region': ?region,
      'workgroupName': workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomainCertificateArn: pulumi.decodeInput(
        map['customDomainCertificateArn'],
        pulumi.decodeString,
      ),
      customDomainName: pulumi.decodeInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workgroupName: pulumi.decodeInput(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
