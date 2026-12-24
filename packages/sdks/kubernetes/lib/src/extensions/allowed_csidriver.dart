// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AllowedCSIDriver represents a single inline CSI Driver that is allowed to be used.
class const AllowedCSIDriver({
  /// Name is the registered name of the CSI driver
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
