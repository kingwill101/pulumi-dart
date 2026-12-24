// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kernel_capabilities.dart';

class const LinuxParameters({
  /// Linux capabilities to add to or remove from the container.
  final pulumi.Input<KernelCapabilities?>? capabilities,

  /// Run an init process that forwards signals and reaps processes.
  final pulumi.Input<bool?>? initProcessEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            KernelCapabilities,
            Map<String, dynamic>
          >(capabilities, (value) => value.toMap()),
      'initProcessEnabled': ?initProcessEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalObjectInput(
        map['capabilities'],
        KernelCapabilities.fromMap,
      ),
      initProcessEnabled: pulumi.decodeOptionalInput(
        map['initProcessEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
