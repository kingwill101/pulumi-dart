// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PacketMirroringMirroredResourceInfoInstanceInfoResponseComputeBeta({
  /// Unique identifier for the instance; defined by the server.
  required final pulumi.Input<String> canonicalUrl,

  /// Resource URL to the virtual machine instance which is being mirrored.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'canonicalUrl': canonicalUrl, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalUrl: pulumi.decodeInput(
        map['canonicalUrl'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
