// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTraffic({
  /// Specifies percent of the traffic to this Revision. This defaults to zero if unspecified.
  final pulumi.Input<int?>? percent,

  /// Revision to which to send this portion of traffic, if traffic allocation is by revision.
  final pulumi.Input<String?>? revision,

  /// Indicates a string to be part of the URI to exclusively reference this target.
  final pulumi.Input<String?>? tag,

  /// The allocation type for this traffic target.
  /// Possible values are: `TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST`, `TRAFFIC_TARGET_ALLOCATION_TYPE_REVISION`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': ?percent,
      'revision': ?revision,
      'tag': ?tag,
      'type': ?type,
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
