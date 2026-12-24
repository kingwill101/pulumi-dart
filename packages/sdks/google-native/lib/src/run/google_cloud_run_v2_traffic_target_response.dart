// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Holds a single traffic routing entry for the Service. Allocations can be done to a specific Revision name, or pointing to the latest Ready Revision.
class const GoogleCloudRunV2TrafficTargetResponse({
  /// Specifies percent of the traffic to this Revision. This defaults to zero if unspecified.
  required final pulumi.Input<int> percent,

  /// Revision to which to send this portion of traffic, if traffic allocation is by revision.
  required final pulumi.Input<String> revision,

  /// Indicates a string to be part of the URI to exclusively reference this target.
  required final pulumi.Input<String> tag,

  /// The allocation type for this traffic target.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': percent,
      'revision': revision,
      'tag': tag,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
