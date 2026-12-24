// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines reference in reply.
class const GoogleCloudDiscoveryengineV1alphaReplyReference({
  /// Anchor text.
  final pulumi.Input<String?>? anchorText,

  /// Anchor text end index.
  final pulumi.Input<int?>? end,

  /// Anchor text start index.
  final pulumi.Input<int?>? start,

  /// URI link reference.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anchorText': ?anchorText,
      'end': ?end,
      'start': ?start,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anchorText: pulumi.decodeOptionalInput(
        map['anchorText'],
        pulumi.decodeString,
      ),
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeInt),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeInt),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
