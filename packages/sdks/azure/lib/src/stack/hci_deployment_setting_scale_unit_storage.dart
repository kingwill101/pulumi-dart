// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitStorage({
  /// The configuration mode of storage. If set to `Express` and your storage is configured as per best practices based on the number of nodes in the cluster. Possible values are `Express`, `InfraOnly` and `KeepStorage`. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> configurationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configurationMode': configurationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationMode: pulumi.decodeInput(
        map['configurationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
