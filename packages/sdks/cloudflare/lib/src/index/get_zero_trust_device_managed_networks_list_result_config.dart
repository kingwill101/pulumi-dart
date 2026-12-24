// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceManagedNetworksListResultConfig({
  /// The SHA-256 hash of the TLS certificate presented by the host found at tls_sockaddr. If absent, regular certificate verification (trusted roots, valid timestamp, etc) will be used to validate the certificate.
  required final pulumi.Input<String> sha256,

  /// A network address of the form "host:port" that the WARP client will use to detect the presence of a TLS host.
  required final pulumi.Input<String> tlsSockaddr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sha256': sha256, 'tlsSockaddr': tlsSockaddr};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sha256: pulumi.decodeInput(map['sha256'], pulumi.decodeString),
      tlsSockaddr: pulumi.decodeInput(map['tlsSockaddr'], pulumi.decodeString),
    );
  }
}
