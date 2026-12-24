// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_custom_error_response.dart';
import 'sub_resource_response.dart';

/// Http listener of an application gateway.
class const ApplicationGatewayHttpListenerResponse({
  /// Custom error configurations of the HTTP listener.
  final pulumi.Input<List<ApplicationGatewayCustomErrorResponse>?>?
  customErrorConfigurations,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Reference to the FirewallPolicy resource.
  final pulumi.Input<SubResourceResponse?>? firewallPolicy,

  /// Frontend IP configuration resource of an application gateway.
  final pulumi.Input<SubResourceResponse?>? frontendIPConfiguration,

  /// Frontend port resource of an application gateway.
  final pulumi.Input<SubResourceResponse?>? frontendPort,

  /// Host name of HTTP listener.
  final pulumi.Input<String?>? hostName,

  /// List of Host names for HTTP Listener that allows special wildcard characters as well.
  final pulumi.Input<List<String>?>? hostNames,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the HTTP listener that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Protocol of the HTTP listener.
  final pulumi.Input<String?>? protocol,

  /// The provisioning state of the HTTP listener resource.
  required final pulumi.Input<String> provisioningState,

  /// Applicable only if protocol is https. Enables SNI for multi-hosting.
  final pulumi.Input<bool?>? requireServerNameIndication,

  /// SSL certificate resource of an application gateway.
  final pulumi.Input<SubResourceResponse?>? sslCertificate,

  /// SSL profile resource of the application gateway.
  final pulumi.Input<SubResourceResponse?>? sslProfile,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customErrorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayCustomErrorResponse>,
            List<Map<String, dynamic>>
          >(
            customErrorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayCustomErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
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
      'hostName': ?hostName,
      'hostNames': ?hostNames,
      'id': ?id,
      'name': ?name,
      'protocol': ?protocol,
      'provisioningState': provisioningState,
      'requireServerNameIndication': ?requireServerNameIndication,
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
      customErrorConfigurations: pulumi.decodeOptionalInput(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayCustomErrorResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        SubResourceResponse.fromMap,
      ),
      frontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['frontendIPConfiguration'],
        SubResourceResponse.fromMap,
      ),
      frontendPort: pulumi.decodeOptionalObjectInput(
        map['frontendPort'],
        SubResourceResponse.fromMap,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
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
      requireServerNameIndication: pulumi.decodeOptionalInput(
        map['requireServerNameIndication'],
        pulumi.decodeBool,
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
