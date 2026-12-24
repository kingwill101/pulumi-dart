// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_group_configured_topology_capability_intended_capability_blocker.dart';

class const InterconnectGroupConfiguredTopologyCapability({
  /// (Output)
  /// Reasons why configuration.topologyCapability.sla differs
  /// from intent.topologyCapability. This list is empty if and only if those
  /// are the same.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      InterconnectGroupConfiguredTopologyCapabilityIntendedCapabilityBlocker
    >?
  >?
  intendedCapabilityBlockers,

  /// (Output)
  /// Which level of reliability this group is configured to
  /// support.
  final pulumi.Input<String?>? supportedSla,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intendedCapabilityBlockers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InterconnectGroupConfiguredTopologyCapabilityIntendedCapabilityBlocker
            >,
            List<Map<String, dynamic>>
          >(
            intendedCapabilityBlockers,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupConfiguredTopologyCapabilityIntendedCapabilityBlocker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportedSla': ?supportedSla,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intendedCapabilityBlockers: pulumi.decodeOptionalInput(
        map['intendedCapabilityBlockers'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectGroupConfiguredTopologyCapabilityIntendedCapabilityBlocker
              .fromMap,
        ),
      ),
      supportedSla: pulumi.decodeOptionalInput(
        map['supportedSla'],
        pulumi.decodeString,
      ),
    );
  }
}
