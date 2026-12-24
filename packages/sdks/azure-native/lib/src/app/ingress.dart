// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_policy.dart';
import 'custom_domain.dart';
import 'ingress_port_mapping.dart';
import 'ingress_sticky_sessions.dart';
import 'ip_security_restriction_rule.dart';
import 'traffic_weight.dart';

/// Container App Ingress configuration.
class Ingress {
  /// Settings to expose additional ports on container app
  final pulumi.Input<List<IngressPortMapping>?>? additionalPortMappings;

  /// Bool indicating if HTTP connections to is allowed. If set to false HTTP connections are automatically redirected to HTTPS connections
  final pulumi.Input<bool?>? allowInsecure;

  /// Client certificate mode for mTLS authentication. Ignore indicates server drops client certificate on forwarding. Accept indicates server forwards client certificate but does not require a client certificate. Require indicates server requires a client certificate.
  final pulumi.Input<dynamic>? clientCertificateMode;

  /// CORS policy for container app
  final pulumi.Input<CorsPolicy?>? corsPolicy;

  /// custom domain bindings for Container Apps' hostnames.
  final pulumi.Input<List<CustomDomain>?>? customDomains;

  /// Exposed Port in containers for TCP traffic from ingress
  final pulumi.Input<int?>? exposedPort;

  /// Bool indicating if app exposes an external http endpoint
  final pulumi.Input<bool?>? external;

  /// Rules to restrict incoming IP address.
  final pulumi.Input<List<IpSecurityRestrictionRule>?>? ipSecurityRestrictions;

  /// Sticky Sessions for Single Revision Mode
  final pulumi.Input<IngressStickySessions?>? stickySessions;

  /// Target Port in containers for traffic from ingress
  final pulumi.Input<int?>? targetPort;

  /// Whether an http app listens on http or https
  final pulumi.Input<dynamic>? targetPortHttpScheme;

  /// Traffic weights for app's revisions
  final pulumi.Input<List<TrafficWeight>?>? traffic;

  /// Ingress transport protocol
  final pulumi.Input<dynamic>? transport;

  /// Creates a new [Ingress].
  /// [additionalPortMappings] Settings to expose additional ports on container app
  /// [allowInsecure] Bool indicating if HTTP connections to is allowed. If set to false HTTP connections are automatically redirected to HTTPS connections
  /// [clientCertificateMode] Client certificate mode for mTLS authentication. Ignore indicates server drops client certificate on forwarding. Accept indicates server forwards client certificate but does not require a client certificate. Require indicates server requires a client certificate.
  /// [corsPolicy] CORS policy for container app
  /// [customDomains] custom domain bindings for Container Apps' hostnames.
  /// [exposedPort] Exposed Port in containers for TCP traffic from ingress
  /// [external] Bool indicating if app exposes an external http endpoint
  /// [ipSecurityRestrictions] Rules to restrict incoming IP address.
  /// [stickySessions] Sticky Sessions for Single Revision Mode
  /// [targetPort] Target Port in containers for traffic from ingress
  /// [targetPortHttpScheme] Whether an http app listens on http or https
  /// [traffic] Traffic weights for app's revisions
  /// [transport] Ingress transport protocol
  new({
    this.additionalPortMappings,
    pulumi.Input<bool?>? allowInsecure,
    this.clientCertificateMode,
    this.corsPolicy,
    this.customDomains,
    this.exposedPort,
    pulumi.Input<bool?>? external,
    this.ipSecurityRestrictions,
    this.stickySessions,
    this.targetPort,
    this.targetPortHttpScheme,
    this.traffic,
    pulumi.Input<dynamic>? transport,
  }) : allowInsecure = allowInsecure ?? pulumi.Input.fromValue(false),
       external = external ?? pulumi.Input.fromValue(false),
       transport = transport ?? pulumi.Input.fromValue('auto');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalPortMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<IngressPortMapping>,
            List<Map<String, dynamic>>
          >(
            additionalPortMappings,
            (value) =>
                pulumi.Input.encodeList<
                  IngressPortMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowInsecure': ?allowInsecure,
      'clientCertificateMode': ?clientCertificateMode,
      'corsPolicy':
          ?pulumi.Input.mapOptionalInputValue<CorsPolicy, Map<String, dynamic>>(
            corsPolicy,
            (value) => value.toMap(),
          ),
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomain>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<CustomDomain, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'exposedPort': ?exposedPort,
      'external': ?external,
      'ipSecurityRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpSecurityRestrictionRule>,
            List<Map<String, dynamic>>
          >(
            ipSecurityRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  IpSecurityRestrictionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stickySessions':
          ?pulumi.Input.mapOptionalInputValue<
            IngressStickySessions,
            Map<String, dynamic>
          >(stickySessions, (value) => value.toMap()),
      'targetPort': ?targetPort,
      'targetPortHttpScheme': ?targetPortHttpScheme,
      'traffic':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficWeight>,
            List<Map<String, dynamic>>
          >(
            traffic,
            (value) =>
                pulumi.Input.encodeList<TrafficWeight, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'transport': ?transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalPortMappings: pulumi.decodeOptionalInput(
        map['additionalPortMappings'],
        (value) => pulumi.decodeObjectList(value, IngressPortMapping.fromMap),
      ),
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      clientCertificateMode: pulumi.decodeOptionalInput(
        map['clientCertificateMode'],
        (value) => value,
      ),
      corsPolicy: pulumi.decodeOptionalObjectInput(
        map['corsPolicy'],
        CorsPolicy.fromMap,
      ),
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) => pulumi.decodeObjectList(value, CustomDomain.fromMap),
      ),
      exposedPort: pulumi.decodeOptionalInput(
        map['exposedPort'],
        pulumi.decodeInt,
      ),
      external: pulumi.decodeOptionalInput(map['external'], pulumi.decodeBool),
      ipSecurityRestrictions: pulumi.decodeOptionalInput(
        map['ipSecurityRestrictions'],
        (value) =>
            pulumi.decodeObjectList(value, IpSecurityRestrictionRule.fromMap),
      ),
      stickySessions: pulumi.decodeOptionalObjectInput(
        map['stickySessions'],
        IngressStickySessions.fromMap,
      ),
      targetPort: pulumi.decodeOptionalInput(
        map['targetPort'],
        pulumi.decodeInt,
      ),
      targetPortHttpScheme: pulumi.decodeOptionalInput(
        map['targetPortHttpScheme'],
        (value) => value,
      ),
      traffic: pulumi.decodeOptionalInput(
        map['traffic'],
        (value) => pulumi.decodeObjectList(value, TrafficWeight.fromMap),
      ),
      transport: pulumi.decodeOptionalInput(map['transport'], (value) => value),
    );
  }
}
