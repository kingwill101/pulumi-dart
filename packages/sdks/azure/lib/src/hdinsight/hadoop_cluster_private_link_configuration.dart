// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_cluster_private_link_configuration_ip_configuration.dart';

class const HadoopClusterPrivateLinkConfiguration({
  /// The ID of the private link service group.
  required final pulumi.Input<String> groupId,

  /// An `ipConfiguration` block as defined below.
  required final pulumi.Input<
    HadoopClusterPrivateLinkConfigurationIpConfiguration
  >
  ipConfiguration,

  /// The name of the private link configuration.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': groupId,
      'ipConfiguration':
          pulumi.Input.mapInputValue<
            HadoopClusterPrivateLinkConfigurationIpConfiguration,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      ipConfiguration: pulumi.decodeObjectInput(
        map['ipConfiguration'],
        HadoopClusterPrivateLinkConfigurationIpConfiguration.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
