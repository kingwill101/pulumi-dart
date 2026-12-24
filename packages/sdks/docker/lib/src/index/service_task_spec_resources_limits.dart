// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecResourcesLimits({
  /// The amount of memory in bytes the container allocates
  final pulumi.Input<int?>? memoryBytes,

  /// CPU shares in units of `1/1e9` (or `10^-9`) of the CPU. Should be at least `1000000`
  final pulumi.Input<int?>? nanoCpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memoryBytes': ?memoryBytes,
      'nanoCpus': ?nanoCpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memoryBytes: pulumi.decodeOptionalInput(
        map['memoryBytes'],
        pulumi.decodeInt,
      ),
      nanoCpus: pulumi.decodeOptionalInput(map['nanoCpus'], pulumi.decodeInt),
    );
  }
}
