// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_backend_http_setting_authentication_certificate.dart';
import 'get_application_gateway_backend_http_setting_connection_draining.dart';

class const GetApplicationGatewayBackendHttpSetting({
  /// The name of the affinity cookie.
  required final pulumi.Input<String> affinityCookieName,

  /// One or more `authenticationCertificate` blocks as defined below.
  required final pulumi.Input<
    List<GetApplicationGatewayBackendHttpSettingAuthenticationCertificate>
  >
  authenticationCertificates,

  /// Whether certificate chain and expiry validation on the backend HTTPS servers is enabled.
  required final pulumi.Input<bool> certificateChainValidationEnabled,

  /// A `connectionDraining` block as defined below.
  required final pulumi.Input<
    List<GetApplicationGatewayBackendHttpSettingConnectionDraining>
  >
  connectionDrainings,

  /// Whether Cookie-Based Affinity is enabled.
  required final pulumi.Input<String> cookieBasedAffinity,

  /// Whether a dedicated backend connection is used.
  required final pulumi.Input<bool> dedicatedBackendConnectionEnabled,

  /// The Hostname which is used for this HTTP Listener.
  required final pulumi.Input<String> hostName,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The URL path to rewrite.
  required final pulumi.Input<String> path,

  /// Whether the host header is picked from the host name of the backend server.
  required final pulumi.Input<bool> pickHostNameFromBackendAddress,

  /// Custom port which is used for probing the backend servers.
  required final pulumi.Input<int> port,

  /// The ID of the associated Probe.
  required final pulumi.Input<String> probeId,

  /// The name of the associated Probe.
  required final pulumi.Input<String> probeName,

  /// The Protocol used for this Probe.
  required final pulumi.Input<String> protocol,

  /// The request timeout in seconds.
  required final pulumi.Input<int> requestTimeout,

  /// The Server Name Indication (SNI) hostname sent to the backend servers.
  required final pulumi.Input<String> sniName,

  /// Whether Server Name Indication (SNI) validation on the backend HTTPS servers is enabled.
  required final pulumi.Input<bool> sniValidationEnabled,

  /// A list of `trustedRootCertificate` names.
  required final pulumi.Input<List<String>> trustedRootCertificateNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityCookieName': affinityCookieName,
      'authenticationCertificates':
          pulumi.Input.mapInputValue<
            List<
              GetApplicationGatewayBackendHttpSettingAuthenticationCertificate
            >,
            List<Map<String, dynamic>>
          >(
            authenticationCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayBackendHttpSettingAuthenticationCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificateChainValidationEnabled': certificateChainValidationEnabled,
      'connectionDrainings':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayBackendHttpSettingConnectionDraining>,
            List<Map<String, dynamic>>
          >(
            connectionDrainings,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayBackendHttpSettingConnectionDraining,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cookieBasedAffinity': cookieBasedAffinity,
      'dedicatedBackendConnectionEnabled': dedicatedBackendConnectionEnabled,
      'hostName': hostName,
      'id': id,
      'name': name,
      'path': path,
      'pickHostNameFromBackendAddress': pickHostNameFromBackendAddress,
      'port': port,
      'probeId': probeId,
      'probeName': probeName,
      'protocol': protocol,
      'requestTimeout': requestTimeout,
      'sniName': sniName,
      'sniValidationEnabled': sniValidationEnabled,
      'trustedRootCertificateNames': trustedRootCertificateNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinityCookieName: pulumi.decodeInput(
        map['affinityCookieName'],
        pulumi.decodeString,
      ),
      authenticationCertificates: pulumi.decodeInput(
        map['authenticationCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayBackendHttpSettingAuthenticationCertificate
              .fromMap,
        ),
      ),
      certificateChainValidationEnabled: pulumi.decodeInput(
        map['certificateChainValidationEnabled'],
        pulumi.decodeBool,
      ),
      connectionDrainings: pulumi.decodeInput(
        map['connectionDrainings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayBackendHttpSettingConnectionDraining.fromMap,
        ),
      ),
      cookieBasedAffinity: pulumi.decodeInput(
        map['cookieBasedAffinity'],
        pulumi.decodeString,
      ),
      dedicatedBackendConnectionEnabled: pulumi.decodeInput(
        map['dedicatedBackendConnectionEnabled'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      pickHostNameFromBackendAddress: pulumi.decodeInput(
        map['pickHostNameFromBackendAddress'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      probeId: pulumi.decodeInput(map['probeId'], pulumi.decodeString),
      probeName: pulumi.decodeInput(map['probeName'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      requestTimeout: pulumi.decodeInput(
        map['requestTimeout'],
        pulumi.decodeInt,
      ),
      sniName: pulumi.decodeInput(map['sniName'], pulumi.decodeString),
      sniValidationEnabled: pulumi.decodeInput(
        map['sniValidationEnabled'],
        pulumi.decodeBool,
      ),
      trustedRootCertificateNames: pulumi.decodeInput(
        map['trustedRootCertificateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
