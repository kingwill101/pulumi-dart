// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitCluster({
  /// Specifies the Azure blob service endpoint, for example, `core.windows.net`. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> azureServiceEndpoint,

  /// Specifies the Azure Storage account name of the cloud witness for the Azure Stack HCI cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> cloudAccountName,

  /// Specifies the name of the cluster. It must be 3-15 characters long and contain only letters, numbers and hyphens. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> name,

  /// Specifies the fileshare path of the local witness for the Azure Stack HCI cluster. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> witnessPath,

  /// Specifies the type of the witness. Possible values are `Cloud`, `FileShare`. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> witnessType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureServiceEndpoint': azureServiceEndpoint,
      'cloudAccountName': cloudAccountName,
      'name': name,
      'witnessPath': witnessPath,
      'witnessType': witnessType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureServiceEndpoint: pulumi.decodeInput(
        map['azureServiceEndpoint'],
        pulumi.decodeString,
      ),
      cloudAccountName: pulumi.decodeInput(
        map['cloudAccountName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      witnessPath: pulumi.decodeInput(map['witnessPath'], pulumi.decodeString),
      witnessType: pulumi.decodeInput(map['witnessType'], pulumi.decodeString),
    );
  }
}
