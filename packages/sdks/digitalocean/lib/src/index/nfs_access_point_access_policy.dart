// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NfsAccessPointAccessPolicy({
  /// Anonymous GID mapped for NFS clients. Defaults to `65534`.
  final pulumi.Input<int?>? anongid,

  /// Anonymous UID mapped for NFS clients. Defaults to `65534`.
  final pulumi.Input<int?>? anonuid,

  /// Whether identity enforcement is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? identityEnforcementEnabled,

  /// List of NFS protocols. Defaults to `["NFS4"]`.
  final pulumi.Input<List<String>?>? protocols,

  /// Squash configuration. Valid values are `NO_SQUASH`, `ROOT_SQUASH`, and `ALL_SQUASH`. Defaults to `ROOT_SQUASH`.
  final pulumi.Input<String?>? squashConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anongid': ?anongid,
      'anonuid': ?anonuid,
      'identityEnforcementEnabled': ?identityEnforcementEnabled,
      'protocols': ?protocols,
      'squashConfig': ?squashConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anongid: pulumi.decodeOptionalInput(map['anongid'], pulumi.decodeInt),
      anonuid: pulumi.decodeOptionalInput(map['anonuid'], pulumi.decodeInt),
      identityEnforcementEnabled: pulumi.decodeOptionalInput(
        map['identityEnforcementEnabled'],
        pulumi.decodeBool,
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      squashConfig: pulumi.decodeOptionalInput(
        map['squashConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
