// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for Istio addon.
class const IstioConfigResponse({
  /// The specified Istio auth mode, either none, or mutual TLS.
  required final pulumi.Input<String> auth,

  /// Whether Istio is enabled for this cluster.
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
