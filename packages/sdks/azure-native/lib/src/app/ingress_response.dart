// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_policy_response.dart';
import 'custom_domain_response.dart';
import 'ingress_port_mapping_response.dart';
import 'ingress_response_sticky_sessions.dart';
import 'ip_security_restriction_rule_response.dart';
import 'traffic_weight_response.dart';

/// Container App Ingress configuration.
class IngressResponse {
  /// Settings to expose additional ports on container app
  final pulumi.Input<List<IngressPortMappingResponse>?>? additionalPortMappings;

  /// Bool indicating if HTTP connections to is allowed. If set to false HTTP connections are automatically redirected to HTTPS connections
  final pulumi.Input<bool?>? allowInsecure;

  /// Client certificate mode for mTLS authentication. Ignore indicates server drops client certificate on forwarding. Accept indicates server forwards client certificate but does not require a client certificate. Require indicates server requires a client certificate.
  final pulumi.Input<String?>? clientCertificateMode;

  /// CORS policy for container app
  final pulumi.Input<CorsPolicyResponse?>? corsPolicy;

  /// custom domain bindings for Container Apps' hostnames.
  final pulumi.Input<List<CustomDomainResponse>?>? customDomains;

  /// Exposed Port in containers for TCP traffic from ingress
  final pulumi.Input<int?>? exposedPort;

  /// Bool indicating if app exposes an external http endpoint
  final pulumi.Input<bool?>? external;

  /// Hostname.
  final pulumi.Input<String> fqdn;

  /// Rules to restrict incoming IP address.
  final pulumi.Input<List<IpSecurityRestrictionRuleResponse>?>?
  ipSecurityRestrictions;

  /// Sticky Sessions for Single Revision Mode
  final pulumi.Input<IngressResponseStickySessions?>? stickySessions;

  /// Target Port in containers for traffic from ingress
  final pulumi.Input<int?>? targetPort;

  /// Whether an http app listens on http or https
  final pulumi.Input<String?>? targetPortHttpScheme;

  /// Traffic weights for app's revisions
  final pulumi.Input<List<TrafficWeightResponse>?>? traffic;

  /// Ingress transport protocol
  final pulumi.Input<String?>? transport;

  /// Creates a new [IngressResponse].
  /// [additionalPortMappings] Settings to expose additional ports on container app
  /// [allowInsecure] Bool indicating if HTTP connections to is allowed. If set to false HTTP connections are automatically redirected to HTTPS connections
  /// [clientCertificateMode] Client certificate mode for mTLS authentication. Ignore indicates server drops client certificate on forwarding. Accept indicates server forwards client certificate but does not require a client certificate. Require indicates server requires a client certificate.
  /// [corsPolicy] CORS policy for container app
  /// [customDomains] custom domain bindings for Container Apps' hostnames.
  /// [exposedPort] Exposed Port in containers for TCP traffic from ingress
  /// [external] Bool indicating if app exposes an external http endpoint
  /// [fqdn] Hostname.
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
    required this.fqdn,
    this.ipSecurityRestrictions,
    this.stickySessions,
    this.targetPort,
    this.targetPortHttpScheme,
    this.traffic,
    pulumi.Input<String?>? transport,
  }) : allowInsecure = allowInsecure ?? pulumi.Input.fromValue(false),
       external = external ?? pulumi.Input.fromValue(false),
       transport = transport ?? pulumi.Input.fromValue('auto');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalPortMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<IngressPortMappingResponse>,
            List<Map<String, dynamic>>
          >(
            additionalPortMappings,
            (value) =>
                pulumi.Input.encodeList<
                  IngressPortMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowInsecure': ?allowInsecure,
      'clientCertificateMode': ?clientCertificateMode,
      'corsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CorsPolicyResponse,
            Map<String, dynamic>
          >(corsPolicy, (value) => value.toMap()),
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainResponse>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exposedPort': ?exposedPort,
      'external': ?external,
      'fqdn': fqdn,
      'ipSecurityRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpSecurityRestrictionRuleResponse>,
            List<Map<String, dynamic>>
          >(
            ipSecurityRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  IpSecurityRestrictionRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stickySessions':
          ?pulumi.Input.mapOptionalInputValue<
            IngressResponseStickySessions,
            Map<String, dynamic>
          >(stickySessions, (value) => value.toMap()),
      'targetPort': ?targetPort,
      'targetPortHttpScheme': ?targetPortHttpScheme,
      'traffic':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficWeightResponse>,
            List<Map<String, dynamic>>
          >(
            traffic,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficWeightResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transport': ?transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalPortMappings: pulumi.decodeOptionalInput(
        map['additionalPortMappings'],
        (value) =>
            pulumi.decodeObjectList(value, IngressPortMappingResponse.fromMap),
      ),
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      clientCertificateMode: pulumi.decodeOptionalInput(
        map['clientCertificateMode'],
        pulumi.decodeString,
      ),
      corsPolicy: pulumi.decodeOptionalObjectInput(
        map['corsPolicy'],
        CorsPolicyResponse.fromMap,
      ),
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) => pulumi.decodeObjectList(value, CustomDomainResponse.fromMap),
      ),
      exposedPort: pulumi.decodeOptionalInput(
        map['exposedPort'],
        pulumi.decodeInt,
      ),
      external: pulumi.decodeOptionalInput(map['external'], pulumi.decodeBool),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      ipSecurityRestrictions: pulumi.decodeOptionalInput(
        map['ipSecurityRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          IpSecurityRestrictionRuleResponse.fromMap,
        ),
      ),
      stickySessions: pulumi.decodeOptionalObjectInput(
        map['stickySessions'],
        IngressResponseStickySessions.fromMap,
      ),
      targetPort: pulumi.decodeOptionalInput(
        map['targetPort'],
        pulumi.decodeInt,
      ),
      targetPortHttpScheme: pulumi.decodeOptionalInput(
        map['targetPortHttpScheme'],
        pulumi.decodeString,
      ),
      traffic: pulumi.decodeOptionalInput(
        map['traffic'],
        (value) =>
            pulumi.decodeObjectList(value, TrafficWeightResponse.fromMap),
      ),
      transport: pulumi.decodeOptionalInput(
        map['transport'],
        pulumi.decodeString,
      ),
    );
  }
}
