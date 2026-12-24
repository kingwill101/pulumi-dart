// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_profile_response.dart';

/// Specifications on VirtualMachines agent pool.
class const VirtualMachinesProfileResponse({
  /// Specifications on how to scale a VirtualMachines agent pool.
  final pulumi.Input<ScaleProfileResponse?>? scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleProfileResponse,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        ScaleProfileResponse.fromMap,
      ),
    );
  }
}
