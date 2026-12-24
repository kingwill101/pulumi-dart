// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_custom_error.dart';
import 'sub_resource.dart';

/// Http listener of an application gateway.
class const ApplicationGatewayHttpListener({
  /// Custom error configurations of the HTTP listener.
  final pulumi.Input<List<ApplicationGatewayCustomError>?>?
  customErrorConfigurations,

  /// Reference to the FirewallPolicy resource.
  final pulumi.Input<SubResource?>? firewallPolicy,

  /// Frontend IP configuration resource of an application gateway.
  final pulumi.Input<SubResource?>? frontendIPConfiguration,

  /// Frontend port resource of an application gateway.
  final pulumi.Input<SubResource?>? frontendPort,

  /// Host name of HTTP listener.
  final pulumi.Input<String?>? hostName,

  /// List of Host names for HTTP Listener that allows special wildcard characters as well.
  final pulumi.Input<List<String>?>? hostNames,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the HTTP listener that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Protocol of the HTTP listener.
  final pulumi.Input<dynamic>? protocol,

  /// Applicable only if protocol is https. Enables SNI for multi-hosting.
  final pulumi.Input<bool?>? requireServerNameIndication,

  /// SSL certificate resource of an application gateway.
  final pulumi.Input<SubResource?>? sslCertificate,

  /// SSL profile resource of the application gateway.
  final pulumi.Input<SubResource?>? sslProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customErrorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayCustomError>,
            List<Map<String, dynamic>>
          >(
            customErrorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayCustomError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'frontendIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(frontendIPConfiguration, (value) => value.toMap()),
      'frontendPort':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(frontendPort, (value) => value.toMap()),
      'hostName': ?hostName,
      'hostNames': ?hostNames,
      'id': ?id,
      'name': ?name,
      'protocol': ?protocol,
      'requireServerNameIndication': ?requireServerNameIndication,
      'sslCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(sslCertificate, (value) => value.toMap()),
      'sslProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(sslProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customErrorConfigurations: pulumi.decodeOptionalInput(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayCustomError.fromMap,
        ),
      ),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        SubResource.fromMap,
      ),
      frontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['frontendIPConfiguration'],
        SubResource.fromMap,
      ),
      frontendPort: pulumi.decodeOptionalObjectInput(
        map['frontendPort'],
        SubResource.fromMap,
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
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      requireServerNameIndication: pulumi.decodeOptionalInput(
        map['requireServerNameIndication'],
        pulumi.decodeBool,
      ),
      sslCertificate: pulumi.decodeOptionalObjectInput(
        map['sslCertificate'],
        SubResource.fromMap,
      ),
      sslProfile: pulumi.decodeOptionalObjectInput(
        map['sslProfile'],
        SubResource.fromMap,
      ),
    );
  }
}
