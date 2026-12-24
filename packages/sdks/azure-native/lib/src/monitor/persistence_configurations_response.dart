// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Persistence options to all pipelines in the instance.
class const PersistenceConfigurationsResponse({
  /// The name of the mounted persistent volume.
  required final pulumi.Input<String> persistentVolumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'persistentVolumeName': persistentVolumeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistentVolumeName: pulumi.decodeInput(
        map['persistentVolumeName'],
        pulumi.decodeString,
      ),
    );
  }
}
