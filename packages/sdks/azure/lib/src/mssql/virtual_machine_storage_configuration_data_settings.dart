// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineStorageConfigurationDataSettings({
  required final pulumi.Input<String> defaultFilePath,
  required final pulumi.Input<List<int>> luns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultFilePath': defaultFilePath, 'luns': luns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultFilePath: pulumi.decodeInput(
        map['defaultFilePath'],
        pulumi.decodeString,
      ),
      luns: pulumi.decodeInput(
        map['luns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
