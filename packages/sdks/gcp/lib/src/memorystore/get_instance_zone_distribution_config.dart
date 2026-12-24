// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceZoneDistributionConfig({
  /// The exact list of zones where the instance currently has active VMs.
  required final pulumi.Input<List<String>> activeZones,

  /// Optional. Current zone distribution mode. Defaults to MULTI_ZONE.
  /// Possible values:
  /// MULTI_ZONE
  /// SINGLE_ZONE Possible values: ["MULTI_ZONE", "SINGLE_ZONE"]
  required final pulumi.Input<String> mode,

  /// Optional. Defines zone where all resources will be allocated with SINGLE_ZONE mode.
  /// Ignored for MULTI_ZONE mode.
  required final pulumi.Input<String> zone,

  /// Specify the zones of a multi-zone instance where Memorystore
  /// instance allocates resources. This flag isn't applicable for single-zone
  /// instances.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeZones': activeZones,
      'mode': mode,
      'zone': zone,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeZones: pulumi.decodeInput(
        map['activeZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
