// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAddonsConfigIstioConfig({
  /// The authentication type between services in Istio. Available options include AUTH_MUTUAL_TLS.
  required final pulumi.Input<String> auth,

  /// The status of the Istio addon, which makes it easy to set up Istio for services in a cluster. It is disabled by default. Set disabled = false to enable.
  required final pulumi.Input<bool> disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'auth': auth, 'disabled': disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeInput(map['auth'], pulumi.decodeString),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
