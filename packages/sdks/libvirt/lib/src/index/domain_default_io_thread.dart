// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultIoThread({
  /// Configures the maximum number of threads in the default IO thread pool, allowing for scalable IO resource handling.
  final pulumi.Input<double?>? poolMax,

  /// Sets the minimum number of threads in the default IO thread pool, ensuring baseline IO resource allocation.
  final pulumi.Input<double?>? poolMin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'poolMax': ?poolMax, 'poolMin': ?poolMin};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      poolMax: pulumi.decodeOptionalInput(map['poolMax'], pulumi.decodeNumber),
      poolMin: pulumi.decodeOptionalInput(map['poolMin'], pulumi.decodeNumber),
    );
  }
}
