// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_service_ssh_public_key_response.dart';

/// SSH configuration for Linux-based VMs running on Azure.
class const ContainerServiceSshConfigurationResponse({
  /// The list of SSH public keys used to authenticate with Linux-based VMs. A maximum of 1 key may be specified.
  required final pulumi.Input<List<ContainerServiceSshPublicKeyResponse>>
  publicKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKeys':
          pulumi.Input.mapInputValue<
            List<ContainerServiceSshPublicKeyResponse>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerServiceSshPublicKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKeys: pulumi.decodeInput(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerServiceSshPublicKeyResponse.fromMap,
        ),
      ),
    );
  }
}
