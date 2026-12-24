// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ObservabilityConfigurationTraceConfiguration({
  /// Implementation provider chosen for tracing App Runner services. Valid values: `AWSXRAY`.
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vendor': ?vendor};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
