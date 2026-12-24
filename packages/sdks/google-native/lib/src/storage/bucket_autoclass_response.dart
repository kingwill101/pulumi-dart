// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The bucket's Autoclass configuration.
class const BucketAutoclassResponse({
  /// Whether or not Autoclass is enabled on this bucket
  required final pulumi.Input<bool> enabled,

  /// The storage class that objects in the bucket eventually transition to if they are not read for a certain length of time. Valid values are NEARLINE and ARCHIVE.
  required final pulumi.Input<String> terminalStorageClass,

  /// A date and time in RFC 3339 format representing the time of the most recent update to "terminalStorageClass".
  required final pulumi.Input<String> terminalStorageClassUpdateTime,

  /// A date and time in RFC 3339 format representing the instant at which "enabled" was last toggled.
  required final pulumi.Input<String> toggleTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'terminalStorageClass': terminalStorageClass,
      'terminalStorageClassUpdateTime': terminalStorageClassUpdateTime,
      'toggleTime': toggleTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      terminalStorageClass: pulumi.decodeInput(
        map['terminalStorageClass'],
        pulumi.decodeString,
      ),
      terminalStorageClassUpdateTime: pulumi.decodeInput(
        map['terminalStorageClassUpdateTime'],
        pulumi.decodeString,
      ),
      toggleTime: pulumi.decodeInput(map['toggleTime'], pulumi.decodeString),
    );
  }
}
