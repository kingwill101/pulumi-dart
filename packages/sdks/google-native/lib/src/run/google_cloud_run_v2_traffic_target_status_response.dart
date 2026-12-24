// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the observed state of a single `TrafficTarget` entry.
class const GoogleCloudRunV2TrafficTargetStatusResponse({
  /// Specifies percent of the traffic to this Revision.
  required final pulumi.Input<int> percent,

  /// Revision to which this traffic is sent.
  required final pulumi.Input<String> revision,

  /// Indicates the string used in the URI to exclusively reference this target.
  required final pulumi.Input<String> tag,

  /// The allocation type for this traffic target.
  required final pulumi.Input<String> type,

  /// Displays the target URI.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': percent,
      'revision': revision,
      'tag': tag,
      'type': type,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
