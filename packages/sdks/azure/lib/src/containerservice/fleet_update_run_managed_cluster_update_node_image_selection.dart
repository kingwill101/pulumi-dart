// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetUpdateRunManagedClusterUpdateNodeImageSelection({
  /// Specifies the node image upgrade type. Possible values are `Latest` and `Consistent`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}
