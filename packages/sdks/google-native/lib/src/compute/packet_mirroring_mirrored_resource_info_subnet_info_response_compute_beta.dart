// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PacketMirroringMirroredResourceInfoSubnetInfoResponseComputeBeta({
  /// Unique identifier for the subnetwork; defined by the server.
  required final pulumi.Input<String> canonicalUrl,

  /// Resource URL to the subnetwork for which traffic from/to all VM instances will be mirrored.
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
