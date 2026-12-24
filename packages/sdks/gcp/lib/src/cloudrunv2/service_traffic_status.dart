// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTrafficStatus({
  /// (Output)
  /// Specifies percent of the traffic to this Revision.
  final pulumi.Input<int?>? percent,

  /// (Output)
  /// Revision to which this traffic is sent.
  final pulumi.Input<String?>? revision,

  /// (Output)
  /// Indicates the string used in the URI to exclusively reference this target.
  final pulumi.Input<String?>? tag,

  /// (Output)
  /// The allocation type for this traffic target.
  final pulumi.Input<String?>? type,

  /// (Output)
  /// Displays the target URI.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': ?percent,
      'revision': ?revision,
      'tag': ?tag,
      'type': ?type,
      'uri': ?uri,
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
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
