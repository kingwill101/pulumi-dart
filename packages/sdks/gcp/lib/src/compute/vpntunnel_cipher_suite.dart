// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpntunnel_cipher_suite_phase1.dart';
import 'vpntunnel_cipher_suite_phase2.dart';

class const VPNTunnelCipherSuite({
  /// Cipher configuration for phase 1 of the IKE protocol.
  /// Structure is documented below.
  final pulumi.Input<VPNTunnelCipherSuitePhase1?>? phase1,

  /// Cipher configuration for phase 2 of the IKE protocol.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedCipherSuitePhase1"&gt;&lt;/a&gt;The `phase1` block supports:
  final pulumi.Input<VPNTunnelCipherSuitePhase2?>? phase2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phase1':
          ?pulumi.Input.mapOptionalInputValue<
            VPNTunnelCipherSuitePhase1,
            Map<String, dynamic>
          >(phase1, (value) => value.toMap()),
      'phase2':
          ?pulumi.Input.mapOptionalInputValue<
            VPNTunnelCipherSuitePhase2,
            Map<String, dynamic>
          >(phase2, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phase1: pulumi.decodeOptionalObjectInput(
        map['phase1'],
        VPNTunnelCipherSuitePhase1.fromMap,
      ),
      phase2: pulumi.decodeOptionalObjectInput(
        map['phase2'],
        VPNTunnelCipherSuitePhase2.fromMap,
      ),
    );
  }
}
