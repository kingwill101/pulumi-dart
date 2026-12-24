// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderManagedInstancesProviderInstanceLaunchTemplateStorageConfiguration({
  /// Size of the tasks volume in GiB. Must be at least 1.
  required final pulumi.Input<int> storageSizeGib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageSizeGib': storageSizeGib};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageSizeGib: pulumi.decodeInput(
        map['storageSizeGib'],
        pulumi.decodeInt,
      ),
    );
  }
}
