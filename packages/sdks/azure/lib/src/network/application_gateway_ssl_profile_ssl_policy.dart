// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewaySslProfileSslPolicy({
  final pulumi.Input<List<String>?>? cipherSuites,

  /// A list of SSL Protocols which should be disabled on this Application Gateway. Possible values are `TLSv1_0`, `TLSv1_1`, `TLSv1_2` and `TLSv1_3`.
  ///
  /// &gt; **Note:** `disabledProtocols` cannot be set when `policyName` or `policyType` are set.
  final pulumi.Input<List<String>?>? disabledProtocols,
  final pulumi.Input<String?>? minProtocolVersion,
  final pulumi.Input<String?>? policyName,

  /// The Type of the Policy. Possible values are `Predefined`, `Custom` and `CustomV2`.
  ///
  /// &gt; **Note:** `policyType` is Required when `policyName` is set - cannot be set if `disabledProtocols` is set.
  final pulumi.Input<String?>? policyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cipherSuites': ?cipherSuites,
      'disabledProtocols': ?disabledProtocols,
      'minProtocolVersion': ?minProtocolVersion,
      'policyName': ?policyName,
      'policyType': ?policyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipherSuites: pulumi.decodeOptionalInput(
        map['cipherSuites'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disabledProtocols: pulumi.decodeOptionalInput(
        map['disabledProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minProtocolVersion: pulumi.decodeOptionalInput(
        map['minProtocolVersion'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
    );
  }
}
