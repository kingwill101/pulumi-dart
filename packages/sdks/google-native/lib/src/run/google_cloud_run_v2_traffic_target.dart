// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_traffic_target_type.dart';

/// Holds a single traffic routing entry for the Service. Allocations can be done to a specific Revision name, or pointing to the latest Ready Revision.
class const GoogleCloudRunV2TrafficTarget({
  /// Specifies percent of the traffic to this Revision. This defaults to zero if unspecified.
  final pulumi.Input<int?>? percent,

  /// Revision to which to send this portion of traffic, if traffic allocation is by revision.
  final pulumi.Input<String?>? revision,

  /// Indicates a string to be part of the URI to exclusively reference this target.
  final pulumi.Input<String?>? tag,

  /// The allocation type for this traffic target.
  final pulumi.Input<GoogleCloudRunV2TrafficTargetType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': ?percent,
      'revision': ?revision,
      'tag': ?tag,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRunV2TrafficTargetType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeInt),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudRunV2TrafficTargetType.fromValue,
      ),
    );
  }
}
