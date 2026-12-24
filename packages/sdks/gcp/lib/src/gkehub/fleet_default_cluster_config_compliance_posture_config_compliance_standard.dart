// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetDefaultClusterConfigCompliancePostureConfigComplianceStandard({
  /// Name of the compliance standard.
  final pulumi.Input<String?>? standard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'standard': ?standard};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      standard: pulumi.decodeOptionalInput(
        map['standard'],
        pulumi.decodeString,
      ),
    );
  }
}
