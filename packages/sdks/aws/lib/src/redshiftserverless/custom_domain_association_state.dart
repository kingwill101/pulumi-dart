// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomDomainAssociation resources.
class const CustomDomainAssociationState({
  /// ARN of the certificate for the custom domain association.
  final pulumi.Input<String?>? customDomainCertificateArn,

  /// Expiration time for the certificate.
  final pulumi.Input<String?>? customDomainCertificateExpiryTime,

  /// Custom domain to associate with the workgroup.
  final pulumi.Input<String?>? customDomainName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the workgroup.
  final pulumi.Input<String?>? workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomainCertificateArn': ?customDomainCertificateArn,
      'customDomainCertificateExpiryTime': ?customDomainCertificateExpiryTime,
      'customDomainName': ?customDomainName,
      'region': ?region,
      'workgroupName': ?workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomainCertificateArn: pulumi.decodeOptionalInput(
        map['customDomainCertificateArn'],
        pulumi.decodeString,
      ),
      customDomainCertificateExpiryTime: pulumi.decodeOptionalInput(
        map['customDomainCertificateExpiryTime'],
        pulumi.decodeString,
      ),
      customDomainName: pulumi.decodeOptionalInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workgroupName: pulumi.decodeOptionalInput(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
