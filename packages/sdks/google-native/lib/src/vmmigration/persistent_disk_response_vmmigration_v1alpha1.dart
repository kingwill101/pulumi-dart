// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of a created Persistent Disk.
class const PersistentDiskResponseVmmigrationV1alpha1({
  /// The URI of the Persistent Disk.
  required final pulumi.Input<String> diskUri,

  /// The ordinal number of the source VM disk.
  required final pulumi.Input<int> sourceDiskNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskUri': diskUri,
      'sourceDiskNumber': sourceDiskNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskUri: pulumi.decodeInput(map['diskUri'], pulumi.decodeString),
      sourceDiskNumber: pulumi.decodeInput(
        map['sourceDiskNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
