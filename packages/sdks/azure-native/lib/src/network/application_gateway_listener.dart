// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Listener of an application gateway.
class const ApplicationGatewayListener({
  /// Frontend IP configuration resource of an application gateway.
  final pulumi.Input<SubResource?>? frontendIPConfiguration,

  /// Frontend port resource of an application gateway.
  final pulumi.Input<SubResource?>? frontendPort,

  /// List of Server Name Indications(SNI) for TLS Multi-site Listener that allows special wildcard characters as well.
  final pulumi.Input<List<String>?>? hostNames,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the listener that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Protocol of the listener.
  final pulumi.Input<dynamic>? protocol,

  /// SSL certificate resource of an application gateway.
  final pulumi.Input<SubResource?>? sslCertificate,

  /// SSL profile resource of the application gateway.
  final pulumi.Input<SubResource?>? sslProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'hostNames': ?hostNames,
      'id': ?id,
      'name': ?name,
      'protocol': ?protocol,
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
      frontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['frontendIPConfiguration'],
        SubResource.fromMap,
      ),
      frontendPort: pulumi.decodeOptionalObjectInput(
        map['frontendPort'],
        SubResource.fromMap,
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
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
