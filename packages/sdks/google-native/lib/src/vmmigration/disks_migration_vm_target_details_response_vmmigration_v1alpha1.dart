// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for the VM created VM as part of disks migration.
class const DisksMigrationVmTargetDetailsResponseVmmigrationV1alpha1({
  /// The URI of the Compute Engine VM.
  required final pulumi.Input<String> vmUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vmUri': vmUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(vmUri: pulumi.decodeInput(map['vmUri'], pulumi.decodeString));
  }
}
