// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Guest disk signature based disk exclusion option when doing enable protection of virtual machine in InMage provider.
class const InMageDiskSignatureExclusionOptions({
  /// The guest signature of disk to be excluded from replication.
  final pulumi.Input<String?>? diskSignature,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskSignature': ?diskSignature};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSignature: pulumi.decodeOptionalInput(
        map['diskSignature'],
        pulumi.decodeString,
      ),
    );
  }
}
