// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_private_link_configuration_ip_configuration.dart';

class const GetApplicationGatewayPrivateLinkConfiguration({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// One or more `ipConfiguration` blocks as defined below.
  required final pulumi.Input<
    List<GetApplicationGatewayPrivateLinkConfigurationIpConfiguration>
  >
  ipConfigurations,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayPrivateLinkConfigurationIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayPrivateLinkConfigurationIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayPrivateLinkConfigurationIpConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
