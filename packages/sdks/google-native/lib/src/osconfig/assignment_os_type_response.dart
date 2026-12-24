// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the criteria for selecting VM Instances by OS type.
class const AssignmentOsTypeResponse({
  /// Targets VM instances with OS Inventory enabled and having the following OS architecture.
  required final pulumi.Input<String> osArchitecture,

  /// Targets VM instances with OS Inventory enabled and having the following OS short name, for example "debian" or "windows".
  required final pulumi.Input<String> osShortName,

  /// Targets VM instances with OS Inventory enabled and having the following following OS version.
  required final pulumi.Input<String> osVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osArchitecture': osArchitecture,
      'osShortName': osShortName,
      'osVersion': osVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osArchitecture: pulumi.decodeInput(
        map['osArchitecture'],
        pulumi.decodeString,
      ),
      osShortName: pulumi.decodeInput(map['osShortName'], pulumi.decodeString),
      osVersion: pulumi.decodeInput(map['osVersion'], pulumi.decodeString),
    );
  }
}
