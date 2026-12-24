// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class OsDisk {
  /// The strategy for creating the OS disk.
  final pulumi.Input<dynamic>? createOption;

  /// The strategy for deleting the OS disk.
  final pulumi.Input<dynamic>? deleteOption;

  /// The size of the disk. Required if the createOption is Ephemeral. Allocations are measured in gibibytes.
  final pulumi.Input<double> diskSizeGB;

  /// Creates a new [OsDisk].
  /// [createOption] The strategy for creating the OS disk.
  /// [deleteOption] The strategy for deleting the OS disk.
  /// [diskSizeGB] The size of the disk. Required if the createOption is Ephemeral. Allocations are measured in gibibytes.
  new({
    pulumi.Input<dynamic>? createOption,
    pulumi.Input<dynamic>? deleteOption,
    required this.diskSizeGB,
  }) : createOption = createOption ?? pulumi.Input.fromValue('Ephemeral'),
       deleteOption = deleteOption ?? pulumi.Input.fromValue('Delete');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createOption': ?createOption,
      'deleteOption': ?deleteOption,
      'diskSizeGB': diskSizeGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createOption: pulumi.decodeOptionalInput(
        map['createOption'],
        (value) => value,
      ),
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        (value) => value,
      ),
      diskSizeGB: pulumi.decodeInput(map['diskSizeGB'], pulumi.decodeNumber),
    );
  }
}
