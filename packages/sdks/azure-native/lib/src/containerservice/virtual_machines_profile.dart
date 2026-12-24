// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_profile.dart';

/// Specifications on VirtualMachines agent pool.
class const VirtualMachinesProfile({
  /// Specifications on how to scale a VirtualMachines agent pool.
  final pulumi.Input<ScaleProfile?>? scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleProfile,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        ScaleProfile.fromMap,
      ),
    );
  }
}
