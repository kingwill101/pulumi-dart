// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_name_endpoint_configuration.dart';
import 'domain_name_mutual_tls_authentication.dart';

/// Input properties used for looking up and filtering DomainName resources.
class const DomainNameState({
  /// ARN of domain name.
  final pulumi.Input<String?>? arn,

  /// ARN for an AWS-managed certificate. AWS Certificate Manager is the only supported source. Used when an edge-optimized domain name is desired. Conflicts with `certificateName`, `certificateBody`, `certificateChain`, `certificatePrivateKey`, `regionalCertificateArn`, and `regionalCertificateName`.
  final pulumi.Input<String?>? certificateArn,

  /// Certificate issued for the domain name being registered, in PEM format. Only valid for `EDGE` endpoint configuration type. Conflicts with `certificateArn`, `regionalCertificateArn`, and `regionalCertificateName`.
  final pulumi.Input<String?>? certificateBody,

  /// Certificate for the CA that issued the certificate, along with any intermediate CA certificates required to create an unbroken chain to a certificate trusted by the intended API clients. Only valid for `EDGE` endpoint configuration type. Conflicts with `certificateArn`, `regionalCertificateArn`, and `regionalCertificateName`.
  final pulumi.Input<String?>? certificateChain,

  /// Unique name to use when registering this certificate as an IAM server certificate. Conflicts with `certificateArn`, `regionalCertificateArn`, and `regionalCertificateName`. Required if `certificateArn` is not set.
  final pulumi.Input<String?>? certificateName,

  /// Private key associated with the domain certificate given in `certificateBody`. Only valid for `EDGE` endpoint configuration type. Conflicts with `certificateArn`, `regionalCertificateArn`, and `regionalCertificateName`.
  final pulumi.Input<String?>? certificatePrivateKey,

  /// Upload date associated with the domain certificate.
  final pulumi.Input<String?>? certificateUploadDate,

  /// Hostname created by CloudFront to represent the distribution that implements this domain name mapping.
  final pulumi.Input<String?>? cloudfrontDomainName,

  /// For convenience, the hosted zone ID (`Z2FDTNDATAQYW2`) that can be used to create a Route53 alias record for the distribution.
  final pulumi.Input<String?>? cloudfrontZoneId,

  /// Fully-qualified domain name to register.
  final pulumi.Input<String?>? domainName,

  /// Identifier for the domain name resource. Supported only for private custom domain names.
  final pulumi.Input<String?>? domainNameId,

  /// Endpoint access mode of the DomainName. Only available for domain names that use security policies that start with `SecurityPolicy_`. Valid values: `BASIC`, `STRICT`.
  final pulumi.Input<String?>? endpointAccessMode,

  /// Configuration block defining API endpoint information including type. See below.
  final pulumi.Input<DomainNameEndpointConfiguration?>? endpointConfiguration,

  /// Mutual TLS authentication configuration for the domain name. See below.
  final pulumi.Input<DomainNameMutualTlsAuthentication?>?
  mutualTlsAuthentication,

  /// ARN of the AWS-issued certificate used to validate custom domain ownership (when `certificateArn` is issued via an ACM Private CA or `mutualTlsAuthentication` is configured with an ACM-imported certificate.)
  final pulumi.Input<String?>? ownershipVerificationCertificateArn,

  /// Stringified JSON policy document that applies to the execute-api service for this DomainName regardless of the caller and Method configuration. Supported only for private custom domain names.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN for an AWS-managed certificate. AWS Certificate Manager is the only supported source. Used when a regional domain name is desired. Conflicts with `certificateArn`, `certificateName`, `certificateBody`, `certificateChain`, and `certificatePrivateKey`.
  final pulumi.Input<String?>? regionalCertificateArn,

  /// User-friendly name of the certificate that will be used by regional endpoint for this domain name. Conflicts with `certificateArn`, `certificateName`, `certificateBody`, `certificateChain`, and `certificatePrivateKey`.
  final pulumi.Input<String?>? regionalCertificateName,

  /// Hostname for the custom domain's regional endpoint.
  final pulumi.Input<String?>? regionalDomainName,

  /// Hosted zone ID that can be used to create a Route53 alias record for the regional endpoint.
  final pulumi.Input<String?>? regionalZoneId,

  /// Mode to route traffic for the domain name. Valid values: `BASE_PATH_MAPPING_ONLY`, `ROUTING_RULE_ONLY`, `ROUTING_RULE_THEN_BASE_PATH_MAPPING`.
  final pulumi.Input<String?>? routingMode,

  /// TLS version + cipher suite for this DomainName. Must be configured to perform drift detection. For a list of valid security policies, see [DomainName](https://docs.aws.amazon.com/apigateway/latest/api/API_DomainName.html) in the Amazon API Gateway API Reference.
  final pulumi.Input<String?>? securityPolicy,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificateArn': ?certificateArn,
      'certificateBody': ?certificateBody,
      'certificateChain': ?certificateChain,
      'certificateName': ?certificateName,
      'certificatePrivateKey': ?certificatePrivateKey,
      'certificateUploadDate': ?certificateUploadDate,
      'cloudfrontDomainName': ?cloudfrontDomainName,
      'cloudfrontZoneId': ?cloudfrontZoneId,
      'domainName': ?domainName,
      'domainNameId': ?domainNameId,
      'endpointAccessMode': ?endpointAccessMode,
      'endpointConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNameEndpointConfiguration,
            Map<String, dynamic>
          >(endpointConfiguration, (value) => value.toMap()),
      'mutualTlsAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNameMutualTlsAuthentication,
            Map<String, dynamic>
          >(mutualTlsAuthentication, (value) => value.toMap()),
      'ownershipVerificationCertificateArn':
          ?ownershipVerificationCertificateArn,
      'policy': ?policy,
      'region': ?region,
      'regionalCertificateArn': ?regionalCertificateArn,
      'regionalCertificateName': ?regionalCertificateName,
      'regionalDomainName': ?regionalDomainName,
      'regionalZoneId': ?regionalZoneId,
      'routingMode': ?routingMode,
      'securityPolicy': ?securityPolicy,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      certificateBody: pulumi.decodeOptionalInput(
        map['certificateBody'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptionalInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      certificatePrivateKey: pulumi.decodeOptionalInput(
        map['certificatePrivateKey'],
        pulumi.decodeString,
      ),
      certificateUploadDate: pulumi.decodeOptionalInput(
        map['certificateUploadDate'],
        pulumi.decodeString,
      ),
      cloudfrontDomainName: pulumi.decodeOptionalInput(
        map['cloudfrontDomainName'],
        pulumi.decodeString,
      ),
      cloudfrontZoneId: pulumi.decodeOptionalInput(
        map['cloudfrontZoneId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainNameId: pulumi.decodeOptionalInput(
        map['domainNameId'],
        pulumi.decodeString,
      ),
      endpointAccessMode: pulumi.decodeOptionalInput(
        map['endpointAccessMode'],
        pulumi.decodeString,
      ),
      endpointConfiguration: pulumi.decodeOptionalObjectInput(
        map['endpointConfiguration'],
        DomainNameEndpointConfiguration.fromMap,
      ),
      mutualTlsAuthentication: pulumi.decodeOptionalObjectInput(
        map['mutualTlsAuthentication'],
        DomainNameMutualTlsAuthentication.fromMap,
      ),
      ownershipVerificationCertificateArn: pulumi.decodeOptionalInput(
        map['ownershipVerificationCertificateArn'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionalCertificateArn: pulumi.decodeOptionalInput(
        map['regionalCertificateArn'],
        pulumi.decodeString,
      ),
      regionalCertificateName: pulumi.decodeOptionalInput(
        map['regionalCertificateName'],
        pulumi.decodeString,
      ),
      regionalDomainName: pulumi.decodeOptionalInput(
        map['regionalDomainName'],
        pulumi.decodeString,
      ),
      regionalZoneId: pulumi.decodeOptionalInput(
        map['regionalZoneId'],
        pulumi.decodeString,
      ),
      routingMode: pulumi.decodeOptionalInput(
        map['routingMode'],
        pulumi.decodeString,
      ),
      securityPolicy: pulumi.decodeOptionalInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
