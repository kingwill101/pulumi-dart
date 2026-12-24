// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties pertaining to the Nfs3Target
class const Nfs3TargetResponse({
  /// IP address or host name of an NFSv3 host (e.g., 10.0.44.44).
  final pulumi.Input<String?>? target,

  /// Identifies the StorageCache usage model to be used for this storage target.
  final pulumi.Input<String?>? usageModel,

  /// Amount of time (in seconds) the cache waits before it checks the back-end storage for file updates.
  final pulumi.Input<int?>? verificationTimer,

  /// Amount of time (in seconds) the cache waits after the last file change before it copies the changed file to back-end storage.
  final pulumi.Input<int?>? writeBackTimer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target': ?target,
      'usageModel': ?usageModel,
      'verificationTimer': ?verificationTimer,
      'writeBackTimer': ?writeBackTimer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      usageModel: pulumi.decodeOptionalInput(
        map['usageModel'],
        pulumi.decodeString,
      ),
      verificationTimer: pulumi.decodeOptionalInput(
        map['verificationTimer'],
        pulumi.decodeInt,
      ),
      writeBackTimer: pulumi.decodeOptionalInput(
        map['writeBackTimer'],
        pulumi.decodeInt,
      ),
    );
  }
}
