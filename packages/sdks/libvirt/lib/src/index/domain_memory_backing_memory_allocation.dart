// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainMemoryBackingMemoryAllocation({
  /// Sets the mode of memory allocation, determining if it is static, dynamic, or configured otherwise.
  final pulumi.Input<String?>? mode,

  /// Specifies the number of threads allocated for managing memory allocation tasks in the domain.
  final pulumi.Input<double?>? threads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'threads': ?threads};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      threads: pulumi.decodeOptionalInput(map['threads'], pulumi.decodeNumber),
    );
  }
}
