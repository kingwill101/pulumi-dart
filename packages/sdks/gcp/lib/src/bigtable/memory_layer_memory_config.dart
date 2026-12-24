// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MemoryLayerMemoryConfig({
  /// (Output)
  /// Reporting the current size of the memory layer in GiB.
  final pulumi.Input<int?>? storageSizeGib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageSizeGib': ?storageSizeGib};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageSizeGib: pulumi.decodeOptionalInput(
        map['storageSizeGib'],
        pulumi.decodeInt,
      ),
    );
  }
}
