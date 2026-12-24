// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_ingress_cor.dart';
import 'get_app_ingress_custom_domain.dart';
import 'get_app_ingress_ip_security_restriction.dart';
import 'get_app_ingress_traffic_weight.dart';

class const GetAppIngress({
  /// Should this ingress allow insecure connections?
  required final pulumi.Input<bool> allowInsecureConnections,

  /// The client certificate mode for the Ingress.
  required final pulumi.Input<String> clientCertificateMode,

  /// A `cors` block as detailed below.
  required final pulumi.Input<List<GetAppIngressCor>> cors,

  /// One or more `customDomain` block as detailed below.
  required final pulumi.Input<List<GetAppIngressCustomDomain>> customDomains,

  /// The exposed port on the container for the Ingress traffic.
  required final pulumi.Input<int> exposedPort,

  /// Is this an external Ingress.
  required final pulumi.Input<bool> externalEnabled,

  /// The FQDN of the ingress.
  required final pulumi.Input<String> fqdn,

  /// One or more `ipSecurityRestriction` blocks for IP-filtering rules as defined below.
  required final pulumi.Input<List<GetAppIngressIpSecurityRestriction>>
  ipSecurityRestrictions,

  /// The target port on the container for the Ingress traffic.
  required final pulumi.Input<int> targetPort,

  /// A `trafficWeight` block as detailed below.
  required final pulumi.Input<List<GetAppIngressTrafficWeight>> trafficWeights,

  /// The transport method for the Ingress.
  required final pulumi.Input<String> transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecureConnections': allowInsecureConnections,
      'clientCertificateMode': clientCertificateMode,
      'cors':
          pulumi.Input.mapInputValue<
            List<GetAppIngressCor>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<GetAppIngressCor, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'customDomains':
          pulumi.Input.mapInputValue<
            List<GetAppIngressCustomDomain>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppIngressCustomDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exposedPort': exposedPort,
      'externalEnabled': externalEnabled,
      'fqdn': fqdn,
      'ipSecurityRestrictions':
          pulumi.Input.mapInputValue<
            List<GetAppIngressIpSecurityRestriction>,
            List<Map<String, dynamic>>
          >(
            ipSecurityRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppIngressIpSecurityRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetPort': targetPort,
      'trafficWeights':
          pulumi.Input.mapInputValue<
            List<GetAppIngressTrafficWeight>,
            List<Map<String, dynamic>>
          >(
            trafficWeights,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppIngressTrafficWeight,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transport': transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecureConnections: pulumi.decodeInput(
        map['allowInsecureConnections'],
        pulumi.decodeBool,
      ),
      clientCertificateMode: pulumi.decodeInput(
        map['clientCertificateMode'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, GetAppIngressCor.fromMap),
      ),
      customDomains: pulumi.decodeInput(
        map['customDomains'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppIngressCustomDomain.fromMap),
      ),
      exposedPort: pulumi.decodeInput(map['exposedPort'], pulumi.decodeInt),
      externalEnabled: pulumi.decodeInput(
        map['externalEnabled'],
        pulumi.decodeBool,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      ipSecurityRestrictions: pulumi.decodeInput(
        map['ipSecurityRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppIngressIpSecurityRestriction.fromMap,
        ),
      ),
      targetPort: pulumi.decodeInput(map['targetPort'], pulumi.decodeInt),
      trafficWeights: pulumi.decodeInput(
        map['trafficWeights'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppIngressTrafficWeight.fromMap),
      ),
      transport: pulumi.decodeInput(map['transport'], pulumi.decodeString),
    );
  }
}
