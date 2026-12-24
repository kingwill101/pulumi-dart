// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_private_link_ip_configuration.dart';

/// Private Link Configuration on an application gateway.
class const ApplicationGatewayPrivateLinkConfiguration({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of application gateway private link ip configurations.
  final pulumi.Input<List<ApplicationGatewayPrivateLinkIpConfiguration>?>?
  ipConfigurations,

  /// Name of the private link configuration that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayPrivateLinkIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPrivateLinkIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateLinkIpConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
