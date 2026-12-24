// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuCache({
  /// Specifies the cache level for CPU configurations, such as L1, L2, or L3.
  final pulumi.Input<double?>? level,

  /// Determines the mode of operation for CPU caches, affecting how data is stored and retrieved.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeNumber),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
