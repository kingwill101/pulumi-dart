// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DomainName resources.
class const DomainNameState({
  /// Domain name that AppSync provides.
  final pulumi.Input<String?>? appsyncDomainName,

  /// ARN of the certificate. This can be an Certificate Manager (ACM) certificate or an Identity and Access Management (IAM) server certificate. The certifiacte must reside in us-east-1.
  final pulumi.Input<String?>? certificateArn,

  /// Description of the Domain Name.
  final pulumi.Input<String?>? description,

  /// Domain name.
  final pulumi.Input<String?>? domainName,

  /// ID of your Amazon Route 53 hosted zone.
  final pulumi.Input<String?>? hostedZoneId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appsyncDomainName': ?appsyncDomainName,
      'certificateArn': ?certificateArn,
      'description': ?description,
      'domainName': ?domainName,
      'hostedZoneId': ?hostedZoneId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appsyncDomainName: pulumi.decodeOptionalInput(
        map['appsyncDomainName'],
        pulumi.decodeString,
      ),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
