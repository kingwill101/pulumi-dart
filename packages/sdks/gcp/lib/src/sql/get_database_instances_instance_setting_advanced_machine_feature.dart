// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingAdvancedMachineFeature({
  /// The number of threads per physical core. Can be 1 or 2.
  required final pulumi.Input<int> threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'threadsPerCore': threadsPerCore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      threadsPerCore: pulumi.decodeInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
    );
  }
}
