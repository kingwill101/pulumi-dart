// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_client_auth_configuration_response.dart';
import 'application_gateway_ssl_policy_response.dart';
import 'sub_resource_response.dart';

/// SSL profile of an application gateway.
class const ApplicationGatewaySslProfileResponse({
  /// Client authentication configuration of the application gateway resource.
  final pulumi.Input<ApplicationGatewayClientAuthConfigurationResponse?>?
  clientAuthConfiguration,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the SSL profile that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the HTTP listener resource.
  required final pulumi.Input<String> provisioningState,

  /// SSL policy of the application gateway resource.
  final pulumi.Input<ApplicationGatewaySslPolicyResponse?>? sslPolicy,

  /// Array of references to application gateway trusted client certificates.
  final pulumi.Input<List<SubResourceResponse>?>? trustedClientCertificates,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayClientAuthConfigurationResponse,
            Map<String, dynamic>
          >(clientAuthConfiguration, (value) => value.toMap()),
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'sslPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewaySslPolicyResponse,
            Map<String, dynamic>
          >(sslPolicy, (value) => value.toMap()),
      'trustedClientCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            trustedClientCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['clientAuthConfiguration'],
        ApplicationGatewayClientAuthConfigurationResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sslPolicy: pulumi.decodeOptionalObjectInput(
        map['sslPolicy'],
        ApplicationGatewaySslPolicyResponse.fromMap,
      ),
      trustedClientCertificates: pulumi.decodeOptionalInput(
        map['trustedClientCertificates'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
