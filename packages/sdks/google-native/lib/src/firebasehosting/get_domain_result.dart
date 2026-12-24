// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_provisioning_response.dart';
import 'domain_redirect_response.dart';

/// Result data returned by getDomain.
class const GetDomainResult({
  /// The domain name of the association.
  final String? domainName,

  /// If set, the domain should redirect with the provided parameters.
  final DomainRedirectResponse? domainRedirect,

  /// Information about the provisioning of certificates and the health of the DNS resolution for the domain.
  final DomainProvisioningResponse? provisioning,

  /// The site name of the association.
  final String? site,

  /// Additional status of the domain association.
  final String? status,

  /// The time at which the domain was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'domainRedirect': ?domainRedirect?.toMap(),
      'provisioning': ?provisioning?.toMap(),
      'site': ?site,
      'status': ?status,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      domainRedirect: pulumi.decodeNullableObject(
        map['domainRedirect'],
        DomainRedirectResponse.fromMap,
      ),
      provisioning: pulumi.decodeNullableObject(
        map['provisioning'],
        DomainProvisioningResponse.fromMap,
      ),
      site: pulumi.decodeOptional(map['site'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
