// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_tenant_customizations_certificate.dart';
import 'distribution_tenant_customizations_geo_restriction.dart';
import 'distribution_tenant_customizations_web_acl.dart';

class const DistributionTenantCustomizations({
  /// Certificate configuration for the tenant (maximum one).
  final pulumi.Input<DistributionTenantCustomizationsCertificate?>? certificate,

  /// Geographic restrictions configuration for the tenant (maximum one).
  final pulumi.Input<DistributionTenantCustomizationsGeoRestriction?>?
  geoRestriction,

  /// Web ACL configuration for the tenant (maximum one).
  final pulumi.Input<DistributionTenantCustomizationsWebAcl?>? webAcl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionTenantCustomizationsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'geoRestriction':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionTenantCustomizationsGeoRestriction,
            Map<String, dynamic>
          >(geoRestriction, (value) => value.toMap()),
      'webAcl':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionTenantCustomizationsWebAcl,
            Map<String, dynamic>
          >(webAcl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        DistributionTenantCustomizationsCertificate.fromMap,
      ),
      geoRestriction: pulumi.decodeOptionalObjectInput(
        map['geoRestriction'],
        DistributionTenantCustomizationsGeoRestriction.fromMap,
      ),
      webAcl: pulumi.decodeOptionalObjectInput(
        map['webAcl'],
        DistributionTenantCustomizationsWebAcl.fromMap,
      ),
    );
  }
}
