// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainNameDomainNameConfiguration({
  /// ARN of an AWS-managed certificate that will be used by the endpoint for the domain name. AWS Certificate Manager is the only supported source. Use the `aws.acm.Certificate` resource to configure an ACM certificate.
  required final pulumi.Input<String> certificateArn,

  /// Endpoint type. Valid values: `REGIONAL`.
  required final pulumi.Input<String> endpointType,

  /// Amazon Route 53 Hosted Zone ID of the endpoint.
  final pulumi.Input<String?>? hostedZoneId,

  /// IP address types that can invoke the domain name. Valid values: `ipv4`, `dualstack`. Use `ipv4` to allow only IPv4 addresses to invoke your domain name, or use `dualstack` to allow both IPv4 and IPv6 addresses to invoke your domain name. Defaults to `ipv4`.
  final pulumi.Input<String?>? ipAddressType,

  /// ARN of the AWS-issued certificate used to validate custom domain ownership (when `certificateArn` is issued via an ACM Private CA or `mutualTlsAuthentication` is configured with an ACM-imported certificate.)
  final pulumi.Input<String?>? ownershipVerificationCertificateArn,

  /// TLS version of the [security policy](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-custom-domain-tls-version.html) for the domain name. Valid values: `TLS_1_2`.
  required final pulumi.Input<String> securityPolicy,

  /// Target domain name.
  final pulumi.Input<String?>? targetDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': certificateArn,
      'endpointType': endpointType,
      'hostedZoneId': ?hostedZoneId,
      'ipAddressType': ?ipAddressType,
      'ownershipVerificationCertificateArn':
          ?ownershipVerificationCertificateArn,
      'securityPolicy': securityPolicy,
      'targetDomainName': ?targetDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ownershipVerificationCertificateArn: pulumi.decodeOptionalInput(
        map['ownershipVerificationCertificateArn'],
        pulumi.decodeString,
      ),
      securityPolicy: pulumi.decodeInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      targetDomainName: pulumi.decodeOptionalInput(
        map['targetDomainName'],
        pulumi.decodeString,
      ),
    );
  }
}
