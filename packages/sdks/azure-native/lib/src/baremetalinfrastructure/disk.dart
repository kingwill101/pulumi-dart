// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the disk information fo the Azure Bare Metal Instance
class const Disk({
  /// Specifies the size of an empty data disk in gigabytes.
  final pulumi.Input<int?>? diskSizeGB,

  /// The disk name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskSizeGB': ?diskSizeGB, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
