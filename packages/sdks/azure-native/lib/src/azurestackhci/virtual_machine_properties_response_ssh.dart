// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_response_public_keys.dart';

/// SSH - contains settings related to ssh configuration
class const VirtualMachinePropertiesResponseSsh({
  /// PublicKeys - The list of SSH public keys used to authenticate with linux based VMs.
  final pulumi.Input<List<VirtualMachinePropertiesResponsePublicKeys>?>?
  publicKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachinePropertiesResponsePublicKeys>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachinePropertiesResponsePublicKeys,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKeys: pulumi.decodeOptionalInput(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachinePropertiesResponsePublicKeys.fromMap,
        ),
      ),
    );
  }
}
