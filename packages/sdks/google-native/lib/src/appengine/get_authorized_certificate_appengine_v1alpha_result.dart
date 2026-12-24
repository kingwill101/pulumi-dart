// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_raw_data_response_appengine_v1alpha.dart';
import 'managed_certificate_response_appengine_v1alpha.dart';

/// Result data returned by getAuthorizedCertificate.
class const GetAuthorizedCertificateAppengineV1alphaResult({
  /// The SSL certificate serving the AuthorizedCertificate resource. This must be obtained independently from a certificate authority.
  final CertificateRawDataResponseAppengineV1alpha? certificateRawData,

  /// The user-specified display name of the certificate. This is not guaranteed to be unique. Example: My Certificate.
  final String? displayName,

  /// Aggregate count of the domain mappings with this certificate mapped. This count includes domain mappings on applications for which the user does not have VIEWER permissions.Only returned by GET or LIST requests when specifically requested by the view=FULL_CERTIFICATE option.
  final int? domainMappingsCount,

  /// Topmost applicable domains of this certificate. This certificate applies to these domains and their subdomains. Example: example.com.
  final List<String>? domainNames,

  /// The time when this certificate expires. To update the renewal time on this certificate, upload an SSL certificate with a different expiration time using AuthorizedCertificates.UpdateAuthorizedCertificate.
  final String? expireTime,

  /// Only applicable if this certificate is managed by App Engine. Managed certificates are tied to the lifecycle of a DomainMapping and cannot be updated or deleted via the AuthorizedCertificates API. If this certificate is manually administered by the user, this field will be empty.
  final ManagedCertificateResponseAppengineV1alpha? managedCertificate,

  /// Full path to the AuthorizedCertificate resource in the API. Example: apps/myapp/authorizedCertificates/12345.
  final String? name,

  /// The full paths to user visible Domain Mapping resources that have this certificate mapped. Example: apps/myapp/domainMappings/example.com.This may not represent the full list of mapped domain mappings if the user does not have VIEWER permissions on all of the applications that have this certificate mapped. See domain_mappings_count for a complete count.Only returned by GET or LIST requests when specifically requested by the view=FULL_CERTIFICATE option.
  final List<String>? visibleDomainMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateRawData': ?certificateRawData?.toMap(),
      'displayName': ?displayName,
      'domainMappingsCount': ?domainMappingsCount,
      'domainNames': ?domainNames,
      'expireTime': ?expireTime,
      'managedCertificate': ?managedCertificate?.toMap(),
      'name': ?name,
      'visibleDomainMappings': ?visibleDomainMappings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateRawData: pulumi.decodeNullableObject(
        map['certificateRawData'],
        CertificateRawDataResponseAppengineV1alpha.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      domainMappingsCount: pulumi.decodeOptional(
        map['domainMappingsCount'],
        pulumi.decodeInt,
      ),
      domainNames: pulumi.decodeOptional(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      managedCertificate: pulumi.decodeNullableObject(
        map['managedCertificate'],
        ManagedCertificateResponseAppengineV1alpha.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      visibleDomainMappings: pulumi.decodeOptional(
        map['visibleDomainMappings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
