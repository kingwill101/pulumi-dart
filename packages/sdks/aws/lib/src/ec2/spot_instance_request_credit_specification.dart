// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpotInstanceRequestCreditSpecification({
  /// Credit option for CPU usage. Valid values include `standard` or `unlimited`. T3, T3a, T4g, T8i, and T9g instances are launched as unlimited by default. T2 instances are launched as standard by default.
  final pulumi.Input<String?>? cpuCredits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuCredits': ?cpuCredits};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCredits: pulumi.decodeOptionalInput(
        map['cpuCredits'],
        pulumi.decodeString,
      ),
    );
  }
}
