// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Listener of an application gateway.
class const ApplicationGatewayListenerResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Frontend IP configuration resource of an application gateway.
  final pulumi.Input<SubResourceResponse?>? frontendIPConfiguration,

  /// Frontend port resource of an application gateway.
  final pulumi.Input<SubResourceResponse?>? frontendPort,

  /// List of Server Name Indications(SNI) for TLS Multi-site Listener that allows special wildcard characters as well.
  final pulumi.Input<List<String>?>? hostNames,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the listener that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Protocol of the listener.
  final pulumi.Input<String?>? protocol,

  /// The provisioning state of the listener resource.
  required final pulumi.Input<String> provisioningState,

  /// SSL certificate resource of an application gateway.
  final pulumi.Input<SubResourceResponse?>? sslCertificate,

  /// SSL profile resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? sslProfile,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'frontendIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(frontendIPConfiguration, (value) => value.toMap()),
      'frontendPort':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(frontendPort, (value) => value.toMap()),
      'hostNames': ?hostNames,
      'id': ?id,
      'name': ?name,
      'protocol': ?protocol,
      'provisioningState': provisioningState,
      'sslCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(sslCertificate, (value) => value.toMap()),
      'sslProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(sslProfile, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      frontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['frontendIPConfiguration'],
        SubResourceResponse.fromMap,
      ),
      frontendPort: pulumi.decodeOptionalObjectInput(
        map['frontendPort'],
        SubResourceResponse.fromMap,
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sslCertificate: pulumi.decodeOptionalObjectInput(
        map['sslCertificate'],
        SubResourceResponse.fromMap,
      ),
      sslProfile: pulumi.decodeOptionalObjectInput(
        map['sslProfile'],
        SubResourceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
