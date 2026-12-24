// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmboot_optimization_state.dart';

/// Optimization is applied on the image for a faster VM boot.
class const ImageTemplatePropertiesVmBoot({
  /// Enabling this field will improve VM boot time by optimizing the final customized image output.
  final pulumi.Input<VMBootOptimizationState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state':
          ?pulumi.Input.mapOptionalInputValue<VMBootOptimizationState, String>(
            state,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        VMBootOptimizationState.fromValue,
      ),
    );
  }
}
