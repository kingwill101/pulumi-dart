// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbSystemPropertiesDbSystemOptions({
  /// The storage option used in DB system.
  /// Possible values:
  /// ASM
  /// LVM
  final pulumi.Input<String?>? storageManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageManagement': ?storageManagement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageManagement: pulumi.decodeOptionalInput(
        map['storageManagement'],
        pulumi.decodeString,
      ),
    );
  }
}
