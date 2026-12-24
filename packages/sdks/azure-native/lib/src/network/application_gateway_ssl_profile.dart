// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_client_auth_configuration.dart';
import 'application_gateway_ssl_policy.dart';
import 'sub_resource.dart';

/// SSL profile of an application gateway.
class const ApplicationGatewaySslProfile({
  /// Client authentication configuration of the application gateway resource.
  final pulumi.Input<ApplicationGatewayClientAuthConfiguration?>?
  clientAuthConfiguration,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the SSL profile that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// SSL policy of the application gateway resource.
  final pulumi.Input<ApplicationGatewaySslPolicy?>? sslPolicy,

  /// Array of references to application gateway trusted client certificates.
  final pulumi.Input<List<SubResource>?>? trustedClientCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayClientAuthConfiguration,
            Map<String, dynamic>
          >(clientAuthConfiguration, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'sslPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewaySslPolicy,
            Map<String, dynamic>
          >(sslPolicy, (value) => value.toMap()),
      'trustedClientCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            trustedClientCertificates,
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
      clientAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['clientAuthConfiguration'],
        ApplicationGatewayClientAuthConfiguration.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sslPolicy: pulumi.decodeOptionalObjectInput(
        map['sslPolicy'],
        ApplicationGatewaySslPolicy.fromMap,
      ),
      trustedClientCertificates: pulumi.decodeOptionalInput(
        map['trustedClientCertificates'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
    );
  }
}
