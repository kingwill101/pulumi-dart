// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_service_ssh_configuration_response.dart';

/// Profile for Linux VMs in the container service cluster.
class const ContainerServiceLinuxProfileResponse({
  /// The administrator username to use for Linux VMs.
  required final pulumi.Input<String> adminUsername,

  /// The SSH configuration for Linux-based VMs running on Azure.
  required final pulumi.Input<ContainerServiceSshConfigurationResponse> ssh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': adminUsername,
      'ssh':
          pulumi.Input.mapInputValue<
            ContainerServiceSshConfigurationResponse,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      ssh: pulumi.decodeObjectInput(
        map['ssh'],
        ContainerServiceSshConfigurationResponse.fromMap,
      ),
    );
  }
}
