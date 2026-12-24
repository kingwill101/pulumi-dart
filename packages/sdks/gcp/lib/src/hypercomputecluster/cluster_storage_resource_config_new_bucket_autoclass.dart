// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceConfigNewBucketAutoclass({
  /// Enables Auto-class feature.
  required final pulumi.Input<bool> enabled,

  /// Terminal storage class of the autoclass bucket
  /// Possible values:
  /// NEARLINE
  /// ARCHIVE
  final pulumi.Input<String?>? terminalStorageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'terminalStorageClass': ?terminalStorageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      terminalStorageClass: pulumi.decodeOptionalInput(
        map['terminalStorageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
