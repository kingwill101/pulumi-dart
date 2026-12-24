// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_container_network_interface_ip_configuration.dart';

class const ProfileContainerNetworkInterface({
  /// One or more `ipConfiguration` blocks as documented below.
  required final pulumi.Input<
    List<ProfileContainerNetworkInterfaceIpConfiguration>
  >
  ipConfigurations,

  /// Specifies the name of the IP Configuration.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<ProfileContainerNetworkInterfaceIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ProfileContainerNetworkInterfaceIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ProfileContainerNetworkInterfaceIpConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
