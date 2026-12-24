// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the criteria for selecting VM Instances by OS type.
class const AssignmentOsType({
  /// Targets VM instances with OS Inventory enabled and having the following OS architecture.
  final pulumi.Input<String?>? osArchitecture,

  /// Targets VM instances with OS Inventory enabled and having the following OS short name, for example "debian" or "windows".
  final pulumi.Input<String?>? osShortName,

  /// Targets VM instances with OS Inventory enabled and having the following following OS version.
  final pulumi.Input<String?>? osVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osArchitecture': ?osArchitecture,
      'osShortName': ?osShortName,
      'osVersion': ?osVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osArchitecture: pulumi.decodeOptionalInput(
        map['osArchitecture'],
        pulumi.decodeString,
      ),
      osShortName: pulumi.decodeOptionalInput(
        map['osShortName'],
        pulumi.decodeString,
      ),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
