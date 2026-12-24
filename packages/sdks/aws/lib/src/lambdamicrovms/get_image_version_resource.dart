// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageVersionResource({
  /// Minimum amount of memory in MiB allocated to the MicroVM.
  required final pulumi.Input<int> minimumMemoryInMib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minimumMemoryInMib': minimumMemoryInMib};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumMemoryInMib: pulumi.decodeInput(
        map['minimumMemoryInMib'],
        pulumi.decodeInt,
      ),
    );
  }
}
