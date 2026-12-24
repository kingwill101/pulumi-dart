// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_name_endpoint_configuration.dart';

/// Result data returned by getDomainName.
class const GetDomainNameResult({
  /// ARN of the found custom domain name.
  final String? arn,

  /// ARN for an AWS-managed certificate that is used by edge-optimized endpoint for this domain name.
  final String? certificateArn,

  /// Name of the certificate that is used by edge-optimized endpoint for this domain name.
  final String? certificateName,

  /// Upload date associated with the domain certificate.
  final String? certificateUploadDate,

  /// Hostname created by CloudFront to represent the distribution that implements this domain name mapping.
  final String? cloudfrontDomainName,

  /// For convenience, the hosted zone ID (`Z2FDTNDATAQYW2`) that can be used to create a Route53 alias record for the distribution.
  final String? cloudfrontZoneId,
  final String? domainName,
  final String? domainNameId,

  /// Endpoint access mode of the DomainName. Only available for domain names that use security policies that start with `SecurityPolicy_`.
  final String? endpointAccessMode,

  /// List of objects with the endpoint configuration of this domain name. See below.
  final List<GetDomainNameEndpointConfiguration>? endpointConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Stringified JSON policy document that applies to the execute-api service for this DomainName regardless of the caller and Method configuration. Supported only for private custom domain names.
  final String? policy,
  final String? region,

  /// ARN for an AWS-managed certificate that is used for validating the regional domain name.
  final String? regionalCertificateArn,

  /// User-friendly name of the certificate that is used by regional endpoint for this domain name.
  final String? regionalCertificateName,

  /// Hostname for the custom domain's regional endpoint.
  final String? regionalDomainName,

  /// Hosted zone ID that can be used to create a Route53 alias record for the regional endpoint.
  final String? regionalZoneId,

  /// Security policy for the domain name.
  final String? securityPolicy,

  /// Key-value map of tags for the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificateArn': ?certificateArn,
      'certificateName': ?certificateName,
      'certificateUploadDate': ?certificateUploadDate,
      'cloudfrontDomainName': ?cloudfrontDomainName,
      'cloudfrontZoneId': ?cloudfrontZoneId,
      'domainName': ?domainName,
      'domainNameId': ?domainNameId,
      'endpointAccessMode': ?endpointAccessMode,
      'endpointConfigurations': ?switch (endpointConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainNameEndpointConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'policy': ?policy,
      'region': ?region,
      'regionalCertificateArn': ?regionalCertificateArn,
      'regionalCertificateName': ?regionalCertificateName,
      'regionalDomainName': ?regionalDomainName,
      'regionalZoneId': ?regionalZoneId,
      'securityPolicy': ?securityPolicy,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificateArn: pulumi.decodeOptional(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptional(
        map['certificateName'],
        pulumi.decodeString,
      ),
      certificateUploadDate: pulumi.decodeOptional(
        map['certificateUploadDate'],
        pulumi.decodeString,
      ),
      cloudfrontDomainName: pulumi.decodeOptional(
        map['cloudfrontDomainName'],
        pulumi.decodeString,
      ),
      cloudfrontZoneId: pulumi.decodeOptional(
        map['cloudfrontZoneId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      domainNameId: pulumi.decodeOptional(
        map['domainNameId'],
        pulumi.decodeString,
      ),
      endpointAccessMode: pulumi.decodeOptional(
        map['endpointAccessMode'],
        pulumi.decodeString,
      ),
      endpointConfigurations: pulumi.decodeOptional(
        map['endpointConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainNameEndpointConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regionalCertificateArn: pulumi.decodeOptional(
        map['regionalCertificateArn'],
        pulumi.decodeString,
      ),
      regionalCertificateName: pulumi.decodeOptional(
        map['regionalCertificateName'],
        pulumi.decodeString,
      ),
      regionalDomainName: pulumi.decodeOptional(
        map['regionalDomainName'],
        pulumi.decodeString,
      ),
      regionalZoneId: pulumi.decodeOptional(
        map['regionalZoneId'],
        pulumi.decodeString,
      ),
      securityPolicy: pulumi.decodeOptional(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
