// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Capability resources.
class const CapabilityState({
  /// The capability that should be applied to the Chaos Studio Target. For supported values please see this Chaos Studio [Fault Library](https://learn.microsoft.com/azure/chaos-studio/chaos-studio-fault-library). Changing this forces a new Chaos Studio Capability to be created.
  final pulumi.Input<String?>? capabilityType,

  /// The Unique Resource Name of the Capability.
  final pulumi.Input<String?>? capabilityUrn,

  /// The Chaos Studio Target that the capability should be applied to. Changing this forces a new Chaos Studio Capability to be created.
  final pulumi.Input<String?>? chaosStudioTargetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilityType': ?capabilityType,
      'capabilityUrn': ?capabilityUrn,
      'chaosStudioTargetId': ?chaosStudioTargetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilityType: pulumi.decodeOptionalInput(
        map['capabilityType'],
        pulumi.decodeString,
      ),
      capabilityUrn: pulumi.decodeOptionalInput(
        map['capabilityUrn'],
        pulumi.decodeString,
      ),
      chaosStudioTargetId: pulumi.decodeOptionalInput(
        map['chaosStudioTargetId'],
        pulumi.decodeString,
      ),
    );
  }
}
