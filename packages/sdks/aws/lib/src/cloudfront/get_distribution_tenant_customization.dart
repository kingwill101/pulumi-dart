// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_distribution_tenant_customization_certificate.dart';
import 'get_distribution_tenant_customization_geo_restriction.dart';
import 'get_distribution_tenant_customization_web_acl.dart';

class const GetDistributionTenantCustomization({
  required final pulumi.Input<
    List<GetDistributionTenantCustomizationCertificate>
  >
  certificates,
  required final pulumi.Input<
    List<GetDistributionTenantCustomizationGeoRestriction>
  >
  geoRestrictions,
  required final pulumi.Input<List<GetDistributionTenantCustomizationWebAcl>>
  webAcls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<GetDistributionTenantCustomizationCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionTenantCustomizationCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'geoRestrictions':
          pulumi.Input.mapInputValue<
            List<GetDistributionTenantCustomizationGeoRestriction>,
            List<Map<String, dynamic>>
          >(
            geoRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionTenantCustomizationGeoRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webAcls':
          pulumi.Input.mapInputValue<
            List<GetDistributionTenantCustomizationWebAcl>,
            List<Map<String, dynamic>>
          >(
            webAcls,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionTenantCustomizationWebAcl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionTenantCustomizationCertificate.fromMap,
        ),
      ),
      geoRestrictions: pulumi.decodeInput(
        map['geoRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionTenantCustomizationGeoRestriction.fromMap,
        ),
      ),
      webAcls: pulumi.decodeInput(
        map['webAcls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionTenantCustomizationWebAcl.fromMap,
        ),
      ),
    );
  }
}
