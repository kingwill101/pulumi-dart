// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmdisk_security_profile.dart';

/// The parameters of a managed disk.
class const VirtualMachineInstanceManagedDiskParameters({
  /// Specifies the security profile for the managed disk.
  final pulumi.Input<VMDiskSecurityProfile?>? securityProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VMDiskSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        VMDiskSecurityProfile.fromMap,
      ),
    );
  }
}
