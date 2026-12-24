// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitOptionalService({
  /// Specifies the name of custom location. A custom location will be created after the deployment is completed. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> customLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customLocation': customLocation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLocation: pulumi.decodeInput(
        map['customLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
