// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalVmExtensionPolicyInstanceSelectorLabelSelector({
  /// Labels as key value pairs.
  final pulumi.Input<Map<String, String>?>? inclusionLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inclusionLabels': ?inclusionLabels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inclusionLabels: pulumi.decodeOptionalInput(
        map['inclusionLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
