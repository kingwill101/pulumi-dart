// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_public_key_response.dart';

/// SSH configuration for Linux based VMs running on Azure
class const SshConfigurationResponse({
  /// The list of SSH public keys used to authenticate with linux based VMs.
  final pulumi.Input<List<SshPublicKeyResponse>?>? publicKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<SshPublicKeyResponse>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<
                  SshPublicKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKeys: pulumi.decodeOptionalInput(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(value, SshPublicKeyResponse.fromMap),
      ),
    );
  }
}
