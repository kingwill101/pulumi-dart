// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'istio_config_auth.dart';

/// Configuration options for Istio addon.
class const IstioConfig({
  /// The specified Istio auth mode, either none, or mutual TLS.
  final pulumi.Input<IstioConfigAuth?>? auth,

  /// Whether Istio is enabled for this cluster.
  final pulumi.Input<bool?>? disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth': ?pulumi.Input.mapOptionalInputValue<IstioConfigAuth, String>(
        auth,
        (value) => value.wireValue,
      ),
      'disabled': ?disabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeEnumOptionalInput(
        map['auth'],
        IstioConfigAuth.fromValue,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
