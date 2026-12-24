// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_ingress_cors.dart';
import 'app_ingress_custom_domain.dart';
import 'app_ingress_ip_security_restriction.dart';
import 'app_ingress_traffic_weight.dart';

class const AppIngress({
  /// Should this ingress allow insecure connections?
  final pulumi.Input<bool?>? allowInsecureConnections,

  /// The client certificate mode for the Ingress. Possible values are `require`, `accept`, and `ignore`.
  final pulumi.Input<String?>? clientCertificateMode,

  /// A `cors` block as defined below.
  final pulumi.Input<AppIngressCors?>? cors,

  /// One or more `customDomain` block as detailed below.
  final pulumi.Input<List<AppIngressCustomDomain>?>? customDomains,

  /// The exposed port on the container for the Ingress traffic.
  ///
  /// &gt; **Note:** `exposedPort` can only be specified when `transport` is set to `tcp`.
  final pulumi.Input<int?>? exposedPort,

  /// Are connections to this Ingress from outside the Container App Environment enabled? Defaults to `false`.
  final pulumi.Input<bool?>? externalEnabled,

  /// The FQDN of the ingress.
  final pulumi.Input<String?>? fqdn,

  /// One or more `ipSecurityRestriction` blocks for IP-filtering rules as defined below.
  final pulumi.Input<List<AppIngressIpSecurityRestriction>?>?
  ipSecurityRestrictions,

  /// The target port on the container for the Ingress traffic.
  required final pulumi.Input<int> targetPort,

  /// One or more `trafficWeight` blocks as detailed below.
  required final pulumi.Input<List<AppIngressTrafficWeight>> trafficWeights,

  /// The transport method for the Ingress. Possible values are `auto`, `http`, `http2` and `tcp`. Defaults to `auto`.
  ///
  /// &gt; **Note:** if `transport` is set to `tcp`, `exposedPort` and `targetPort` should be set at the same time.
  final pulumi.Input<String?>? transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecureConnections': ?allowInsecureConnections,
      'clientCertificateMode': ?clientCertificateMode,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            AppIngressCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppIngressCustomDomain>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  AppIngressCustomDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exposedPort': ?exposedPort,
      'externalEnabled': ?externalEnabled,
      'fqdn': ?fqdn,
      'ipSecurityRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppIngressIpSecurityRestriction>,
            List<Map<String, dynamic>>
          >(
            ipSecurityRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  AppIngressIpSecurityRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetPort': targetPort,
      'trafficWeights':
          pulumi.Input.mapInputValue<
            List<AppIngressTrafficWeight>,
            List<Map<String, dynamic>>
          >(
            trafficWeights,
            (value) =>
                pulumi.Input.encodeList<
                  AppIngressTrafficWeight,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transport': ?transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecureConnections: pulumi.decodeOptionalInput(
        map['allowInsecureConnections'],
        pulumi.decodeBool,
      ),
      clientCertificateMode: pulumi.decodeOptionalInput(
        map['clientCertificateMode'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        AppIngressCors.fromMap,
      ),
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) =>
            pulumi.decodeObjectList(value, AppIngressCustomDomain.fromMap),
      ),
      exposedPort: pulumi.decodeOptionalInput(
        map['exposedPort'],
        pulumi.decodeInt,
      ),
      externalEnabled: pulumi.decodeOptionalInput(
        map['externalEnabled'],
        pulumi.decodeBool,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      ipSecurityRestrictions: pulumi.decodeOptionalInput(
        map['ipSecurityRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          AppIngressIpSecurityRestriction.fromMap,
        ),
      ),
      targetPort: pulumi.decodeInput(map['targetPort'], pulumi.decodeInt),
      trafficWeights: pulumi.decodeInput(
        map['trafficWeights'],
        (value) =>
            pulumi.decodeObjectList(value, AppIngressTrafficWeight.fromMap),
      ),
      transport: pulumi.decodeOptionalInput(
        map['transport'],
        pulumi.decodeString,
      ),
    );
  }
}
