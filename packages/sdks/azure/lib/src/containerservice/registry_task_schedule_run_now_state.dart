// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegistryTaskScheduleRunNow resources.
class const RegistryTaskScheduleRunNowState({
  /// The ID of the Container Registry Task that to be scheduled. Changing this forces a new Container Registry Task Schedule to be created.
  final pulumi.Input<String?>? containerRegistryTaskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryTaskId': ?containerRegistryTaskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryTaskId: pulumi.decodeOptionalInput(
        map['containerRegistryTaskId'],
        pulumi.decodeString,
      ),
    );
  }
}
