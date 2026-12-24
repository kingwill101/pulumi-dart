// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the resource properties.
class const OsProfileForVMInstanceResponse({
  /// Gets or sets computer name.
  final pulumi.Input<String?>? computerName,

  /// Gets or sets os sku.
  required final pulumi.Input<String> osSku,

  /// Gets or sets the type of the os.
  required final pulumi.Input<String> osType,

  /// Gets os version.
  required final pulumi.Input<String> osVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerName': ?computerName,
      'osSku': osSku,
      'osType': osType,
      'osVersion': osVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      osSku: pulumi.decodeInput(map['osSku'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeInput(map['osVersion'], pulumi.decodeString),
    );
  }
}
