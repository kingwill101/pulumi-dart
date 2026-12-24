// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_connection_draining.dart';
import 'sub_resource.dart';

/// Backend address pool settings of an application gateway.
class const ApplicationGatewayBackendHttpSettings({
  /// Cookie name to use for the affinity cookie.
  final pulumi.Input<String?>? affinityCookieName,

  /// Array of references to application gateway authentication certificates.
  final pulumi.Input<List<SubResource>?>? authenticationCertificates,

  /// Connection draining of the backend http settings resource.
  final pulumi.Input<ApplicationGatewayConnectionDraining?>? connectionDraining,

  /// Cookie based affinity.
  final pulumi.Input<dynamic>? cookieBasedAffinity,

  /// Host header to be sent to the backend servers.
  final pulumi.Input<String?>? hostName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the backend http settings that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Path which should be used as a prefix for all HTTP requests. Null means no path will be prefixed. Default value is null.
  final pulumi.Input<String?>? path,

  /// Whether to pick host header should be picked from the host name of the backend server. Default value is false.
  final pulumi.Input<bool?>? pickHostNameFromBackendAddress,

  /// The destination port on the backend.
  final pulumi.Input<int?>? port,

  /// Probe resource of an application gateway.
  final pulumi.Input<SubResource?>? probe,

  /// Whether the probe is enabled. Default value is false.
  final pulumi.Input<bool?>? probeEnabled,

  /// The protocol used to communicate with the backend.
  final pulumi.Input<dynamic>? protocol,

  /// Request timeout in seconds. Application Gateway will fail the request if response is not received within RequestTimeout. Acceptable values are from 1 second to 86400 seconds.
  final pulumi.Input<int?>? requestTimeout,

  /// Array of references to application gateway trusted root certificates.
  final pulumi.Input<List<SubResource>?>? trustedRootCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityCookieName': ?affinityCookieName,
      'authenticationCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            authenticationCertificates,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'connectionDraining':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayConnectionDraining,
            Map<String, dynamic>
          >(connectionDraining, (value) => value.toMap()),
      'cookieBasedAffinity': ?cookieBasedAffinity,
      'hostName': ?hostName,
      'id': ?id,
      'name': ?name,
      'path': ?path,
      'pickHostNameFromBackendAddress': ?pickHostNameFromBackendAddress,
      'port': ?port,
      'probe':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(probe, (value) => value.toMap()),
      'probeEnabled': ?probeEnabled,
      'protocol': ?protocol,
      'requestTimeout': ?requestTimeout,
      'trustedRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            trustedRootCertificates,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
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
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      connectionDraining: pulumi.decodeOptionalObjectInput(
        map['connectionDraining'],
        ApplicationGatewayConnectionDraining.fromMap,
      ),
      cookieBasedAffinity: pulumi.decodeOptionalInput(
        map['cookieBasedAffinity'],
        (value) => value,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pickHostNameFromBackendAddress: pulumi.decodeOptionalInput(
        map['pickHostNameFromBackendAddress'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      probe: pulumi.decodeOptionalObjectInput(
        map['probe'],
        SubResource.fromMap,
      ),
      probeEnabled: pulumi.decodeOptionalInput(
        map['probeEnabled'],
        pulumi.decodeBool,
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      requestTimeout: pulumi.decodeOptionalInput(
        map['requestTimeout'],
        pulumi.decodeInt,
      ),
      trustedRootCertificates: pulumi.decodeOptionalInput(
        map['trustedRootCertificates'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
    );
  }
}
