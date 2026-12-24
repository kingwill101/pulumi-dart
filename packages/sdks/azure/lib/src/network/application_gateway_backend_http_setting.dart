// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_http_setting_authentication_certificate.dart';
import 'application_gateway_backend_http_setting_connection_draining.dart';

class const ApplicationGatewayBackendHttpSetting({
  /// The name of the affinity cookie.
  final pulumi.Input<String?>? affinityCookieName,

  /// One or more `authenticationCertificateBackend` blocks as defined below.
  final pulumi.Input<
    List<ApplicationGatewayBackendHttpSettingAuthenticationCertificate>?
  >?
  authenticationCertificates,

  /// Whether to validate the certificate chain and expiry on the backend HTTPS servers. Defaults to `true`.
  final pulumi.Input<bool?>? certificateChainValidationEnabled,

  /// A `connectionDraining` block as defined below.
  final pulumi.Input<ApplicationGatewayBackendHttpSettingConnectionDraining?>?
  connectionDraining,

  /// Is Cookie-Based Affinity enabled? Possible values are `Enabled` and `Disabled`.
  required final pulumi.Input<String> cookieBasedAffinity,

  /// Whether to use a dedicated backend connection. Defaults to `false`.
  final pulumi.Input<bool?>? dedicatedBackendConnectionEnabled,

  /// Host header to be sent to the backend servers. Cannot be set if `pickHostNameFromBackendAddress` is set to `true`.
  final pulumi.Input<String?>? hostName,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The name of the Authentication Certificate.
  required final pulumi.Input<String> name,

  /// The Path which should be used as a prefix for all HTTP requests.
  final pulumi.Input<String?>? path,

  /// Whether host header should be picked from the host name of the backend server. Defaults to `false`.
  final pulumi.Input<bool?>? pickHostNameFromBackendAddress,

  /// The port which should be used for this Backend HTTP Settings Collection.
  required final pulumi.Input<int> port,

  /// The ID of the associated Probe.
  final pulumi.Input<String?>? probeId,

  /// The name of an associated HTTP Probe.
  final pulumi.Input<String?>? probeName,

  /// The Protocol which should be used. Possible values are `Http` and `Https`.
  required final pulumi.Input<String> protocol,

  /// The request timeout in seconds, which must be between 1 and 86400 seconds. Defaults to `30`.
  final pulumi.Input<int?>? requestTimeout,

  /// The Server Name Indication (SNI) hostname to send to the backend servers.
  ///
  /// &gt; **Note:** `sniName` can only be set when `sniValidationEnabled` is set to `true`.
  final pulumi.Input<String?>? sniName,

  /// Whether to enable Server Name Indication (SNI) validation on the backend HTTPS servers. Defaults to `true`.
  final pulumi.Input<bool?>? sniValidationEnabled,

  /// A list of `trustedRootCertificate` names.
  final pulumi.Input<List<String>?>? trustedRootCertificateNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityCookieName': ?affinityCookieName,
      'authenticationCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendHttpSettingAuthenticationCertificate>,
            List<Map<String, dynamic>>
          >(
            authenticationCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendHttpSettingAuthenticationCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificateChainValidationEnabled': ?certificateChainValidationEnabled,
      'connectionDraining':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayBackendHttpSettingConnectionDraining,
            Map<String, dynamic>
          >(connectionDraining, (value) => value.toMap()),
      'cookieBasedAffinity': cookieBasedAffinity,
      'dedicatedBackendConnectionEnabled': ?dedicatedBackendConnectionEnabled,
      'hostName': ?hostName,
      'id': ?id,
      'name': name,
      'path': ?path,
      'pickHostNameFromBackendAddress': ?pickHostNameFromBackendAddress,
      'port': port,
      'probeId': ?probeId,
      'probeName': ?probeName,
      'protocol': protocol,
      'requestTimeout': ?requestTimeout,
      'sniName': ?sniName,
      'sniValidationEnabled': ?sniValidationEnabled,
      'trustedRootCertificateNames': ?trustedRootCertificateNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinityCookieName: pulumi.decodeOptionalInput(
        map['affinityCookieName'],
        pulumi.decodeString,
      ),
      authenticationCertificates: pulumi.decodeOptionalInput(
        map['authenticationCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendHttpSettingAuthenticationCertificate.fromMap,
        ),
      ),
      certificateChainValidationEnabled: pulumi.decodeOptionalInput(
        map['certificateChainValidationEnabled'],
        pulumi.decodeBool,
      ),
      connectionDraining: pulumi.decodeOptionalObjectInput(
        map['connectionDraining'],
        ApplicationGatewayBackendHttpSettingConnectionDraining.fromMap,
      ),
      cookieBasedAffinity: pulumi.decodeInput(
        map['cookieBasedAffinity'],
        pulumi.decodeString,
      ),
      dedicatedBackendConnectionEnabled: pulumi.decodeOptionalInput(
        map['dedicatedBackendConnectionEnabled'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pickHostNameFromBackendAddress: pulumi.decodeOptionalInput(
        map['pickHostNameFromBackendAddress'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      probeId: pulumi.decodeOptionalInput(map['probeId'], pulumi.decodeString),
      probeName: pulumi.decodeOptionalInput(
        map['probeName'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      requestTimeout: pulumi.decodeOptionalInput(
        map['requestTimeout'],
        pulumi.decodeInt,
      ),
      sniName: pulumi.decodeOptionalInput(map['sniName'], pulumi.decodeString),
      sniValidationEnabled: pulumi.decodeOptionalInput(
        map['sniValidationEnabled'],
        pulumi.decodeBool,
      ),
      trustedRootCertificateNames: pulumi.decodeOptionalInput(
        map['trustedRootCertificateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
