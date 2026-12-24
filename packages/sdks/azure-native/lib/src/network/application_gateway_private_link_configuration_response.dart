// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_private_link_ip_configuration_response.dart';

/// Private Link Configuration on an application gateway.
class const ApplicationGatewayPrivateLinkConfigurationResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of application gateway private link ip configurations.
  final pulumi.Input<
    List<ApplicationGatewayPrivateLinkIpConfigurationResponse>?
  >?
  ipConfigurations,

  /// Name of the private link configuration that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the application gateway private link configuration.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayPrivateLinkIpConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPrivateLinkIpConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateLinkIpConfigurationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
