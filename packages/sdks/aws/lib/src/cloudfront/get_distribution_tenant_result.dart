// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_distribution_tenant_customization.dart';
import 'get_distribution_tenant_domain.dart';
import 'get_distribution_tenant_managed_certificate_request.dart';
import 'get_distribution_tenant_parameter.dart';

/// Result data returned by getDistributionTenant.
class const GetDistributionTenantResult({
  /// ARN for the distribution tenant.
  final String? arn,

  /// The CloudFront connection group the tenant is associated with.
  final String? connectionGroupId,
  final List<GetDistributionTenantCustomization>? customizations,

  /// The ID of the CloudFront distribution the tenant is associated with.
  final String? distributionId,
  final String? domain,

  /// List of domains for the distribution tenant.
  final List<GetDistributionTenantDomain>? domains,

  /// Whether the distribution tenant is enabled.
  final bool? enabled,

  /// Current version of the distribution tenant's information. For example:
  /// `E2QWRUHAPOMQZL`.
  final String? etag,
  final String? id,
  final List<GetDistributionTenantManagedCertificateRequest>?
  managedCertificateRequests,
  final String? name,
  final List<GetDistributionTenantParameter>? parameters,

  /// Current status of the distribution tenant. `Deployed` if the
  /// distribution tenant's information is fully propagated throughout the Amazon
  /// CloudFront system.
  final String? status,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectionGroupId': ?connectionGroupId,
      'customizations': ?switch (customizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDistributionTenantCustomization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'distributionId': ?distributionId,
      'domain': ?domain,
      'domains': ?switch (domains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDistributionTenantDomain,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enabled': ?enabled,
      'etag': ?etag,
      'id': ?id,
      'managedCertificateRequests': ?switch (managedCertificateRequests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDistributionTenantManagedCertificateRequest,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDistributionTenantParameter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      connectionGroupId: pulumi.decodeOptional(
        map['connectionGroupId'],
        pulumi.decodeString,
      ),
      customizations: pulumi.decodeOptional(
        map['customizations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionTenantCustomization.fromMap,
        ),
      ),
      distributionId: pulumi.decodeOptional(
        map['distributionId'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) =>
            pulumi.decodeObjectList(value, GetDistributionTenantDomain.fromMap),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedCertificateRequests: pulumi.decodeOptional(
        map['managedCertificateRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionTenantManagedCertificateRequest.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionTenantParameter.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
