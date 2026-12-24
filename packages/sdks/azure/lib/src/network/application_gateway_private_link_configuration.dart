// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_private_link_configuration_ip_configuration.dart';

class const ApplicationGatewayPrivateLinkConfiguration({
  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// One or more `ipConfiguration` blocks as defined below.
  ///
  /// &gt; **Note:** The `AllowApplicationGatewayPrivateLink` feature must be registered on the subscription before enabling private link
  ///
  /// ```bash
  /// az feature register --name AllowApplicationGatewayPrivateLink --namespace Microsoft.Network
  /// ```
  required final pulumi.Input<
    List<ApplicationGatewayPrivateLinkConfigurationIpConfiguration>
  >
  ipConfigurations,

  /// The name of the private link configuration.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<ApplicationGatewayPrivateLinkConfigurationIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayPrivateLinkConfigurationIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayPrivateLinkConfigurationIpConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
