// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines reference in reply.
class const GoogleCloudDiscoveryengineV1alphaReplyReferenceResponse({
  /// Anchor text.
  required final pulumi.Input<String> anchorText,

  /// Anchor text end index.
  required final pulumi.Input<int> end,

  /// Anchor text start index.
  required final pulumi.Input<int> start,

  /// URI link reference.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anchorText': anchorText,
      'end': end,
      'start': start,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anchorText: pulumi.decodeInput(map['anchorText'], pulumi.decodeString),
      end: pulumi.decodeInput(map['end'], pulumi.decodeInt),
      start: pulumi.decodeInput(map['start'], pulumi.decodeInt),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
