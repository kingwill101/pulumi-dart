// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_public_key.dart';

/// SSH configuration for Linux based VMs running on Azure
class const SshConfiguration({
  /// The list of SSH public keys used to authenticate with linux based VMs.
  final pulumi.Input<List<SshPublicKey>?>? publicKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<SshPublicKey>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<SshPublicKey, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKeys: pulumi.decodeOptionalInput(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(value, SshPublicKey.fromMap),
      ),
    );
  }
}
