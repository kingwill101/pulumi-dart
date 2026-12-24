// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_tenant_customizations.dart';
import 'distribution_tenant_domain.dart';
import 'distribution_tenant_managed_certificate_request.dart';
import 'distribution_tenant_parameter.dart';
import 'distribution_tenant_timeouts.dart';

/// Input properties used for looking up and filtering DistributionTenant resources.
class const DistributionTenantState({
  /// ARN of the distribution tenant.
  final pulumi.Input<String?>? arn,

  /// ID of the connection group for the distribution tenant. If not specified, CloudFront uses the default connection group.
  final pulumi.Input<String?>? connectionGroupId,

  /// Customizations for the distribution tenant (maximum one).
  final pulumi.Input<DistributionTenantCustomizations?>? customizations,

  /// ID of the multi-tenant distribution.
  final pulumi.Input<String?>? distributionId,

  /// Set of domains associated with the distribution tenant.
  final pulumi.Input<List<DistributionTenantDomain>?>? domains,

  /// Whether the distribution tenant is enabled to serve traffic. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Current version of the distribution tenant.
  final pulumi.Input<String?>? etag,

  /// Managed certificate request for CloudFront managed ACM certificate (maximum one).
  final pulumi.Input<DistributionTenantManagedCertificateRequest?>?
  managedCertificateRequest,

  /// Name of the distribution tenant.
  final pulumi.Input<String?>? name,

  /// Set of parameter values for the distribution tenant.
  final pulumi.Input<List<DistributionTenantParameter>?>? parameters,

  /// Current status of the distribution tenant.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<DistributionTenantTimeouts?>? timeouts,

  /// If enabled, the resource will wait for the distribution tenant status to change from `InProgress` to `Deployed`. Setting this to `false` will skip the process. Default: `true`.
  final pulumi.Input<bool?>? waitForDeployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectionGroupId': ?connectionGroupId,
      'customizations':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionTenantCustomizations,
            Map<String, dynamic>
          >(customizations, (value) => value.toMap()),
      'distributionId': ?distributionId,
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionTenantDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionTenantDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'etag': ?etag,
      'managedCertificateRequest':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionTenantManagedCertificateRequest,
            Map<String, dynamic>
          >(managedCertificateRequest, (value) => value.toMap()),
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionTenantParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionTenantParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionTenantTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'waitForDeployment': ?waitForDeployment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      connectionGroupId: pulumi.decodeOptionalInput(
        map['connectionGroupId'],
        pulumi.decodeString,
      ),
      customizations: pulumi.decodeOptionalObjectInput(
        map['customizations'],
        DistributionTenantCustomizations.fromMap,
      ),
      distributionId: pulumi.decodeOptionalInput(
        map['distributionId'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) =>
            pulumi.decodeObjectList(value, DistributionTenantDomain.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      managedCertificateRequest: pulumi.decodeOptionalObjectInput(
        map['managedCertificateRequest'],
        DistributionTenantManagedCertificateRequest.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, DistributionTenantParameter.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DistributionTenantTimeouts.fromMap,
      ),
      waitForDeployment: pulumi.decodeOptionalInput(
        map['waitForDeployment'],
        pulumi.decodeBool,
      ),
    );
  }
}
