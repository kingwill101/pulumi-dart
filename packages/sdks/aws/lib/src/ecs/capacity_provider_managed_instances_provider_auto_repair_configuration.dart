// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderManagedInstancesProviderAutoRepairConfiguration({
  /// Whether to use Amazon ECS managed auto repair. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? actionsStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actionsStatus': ?actionsStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsStatus: pulumi.decodeOptionalInput(
        map['actionsStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
