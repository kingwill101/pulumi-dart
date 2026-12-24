// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorEnvironmentPropertyEnvironmentInfo({
  /// The ID of the Dynatrace environment to be created.
  required final pulumi.Input<String> environmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'environmentId': environmentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
