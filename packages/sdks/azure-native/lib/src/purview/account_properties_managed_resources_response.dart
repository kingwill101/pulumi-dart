// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the resource identifiers of the managed resources.
class const AccountPropertiesManagedResourcesResponse({
  /// Gets the managed event hub namespace resource identifier.
  required final pulumi.Input<String> eventHubNamespace,

  /// Gets the managed resource group resource identifier. This resource group will host resource dependencies for the account.
  required final pulumi.Input<String> resourceGroup,

  /// Gets the managed storage account resource identifier.
  required final pulumi.Input<String> storageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubNamespace': eventHubNamespace,
      'resourceGroup': resourceGroup,
      'storageAccount': storageAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubNamespace: pulumi.decodeInput(
        map['eventHubNamespace'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      storageAccount: pulumi.decodeInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
