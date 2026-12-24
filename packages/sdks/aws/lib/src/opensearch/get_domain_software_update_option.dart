// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainSoftwareUpdateOption({
  /// Enabled or disabled.
  required final pulumi.Input<bool> autoSoftwareUpdateEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoSoftwareUpdateEnabled': autoSoftwareUpdateEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoSoftwareUpdateEnabled: pulumi.decodeInput(
        map['autoSoftwareUpdateEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
