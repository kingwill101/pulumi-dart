// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMoqRelayConfigUpstreamsUpstream({
  /// Upstream MOQT server publisher URL. Must be an absolute URL with a
  /// host and a scheme the relay can dial: moqt:// (raw QUIC) or https://
  /// (WebTransport). Validated on update (PUT); rejected with 21013.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(url: pulumi.decodeInput(map['url'], pulumi.decodeString));
  }
}
