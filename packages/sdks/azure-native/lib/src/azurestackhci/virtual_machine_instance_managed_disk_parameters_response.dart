// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmdisk_security_profile_response.dart';

/// The parameters of a managed disk.
class const VirtualMachineInstanceManagedDiskParametersResponse({
  /// Specifies the security profile for the managed disk.
  final pulumi.Input<VMDiskSecurityProfileResponse?>? securityProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VMDiskSecurityProfileResponse,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        VMDiskSecurityProfileResponse.fromMap,
      ),
    );
  }
}
