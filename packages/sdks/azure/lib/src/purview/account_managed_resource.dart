// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountManagedResource({
  /// The ID of the managed event hub namespace.
  final pulumi.Input<String?>? eventHubNamespaceId,

  /// The ID of the managed resource group.
  final pulumi.Input<String?>? resourceGroupId,

  /// The ID of the managed storage account.
  final pulumi.Input<String?>? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubNamespaceId': ?eventHubNamespaceId,
      'resourceGroupId': ?resourceGroupId,
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubNamespaceId: pulumi.decodeOptionalInput(
        map['eventHubNamespaceId'],
        pulumi.decodeString,
      ),
      resourceGroupId: pulumi.decodeOptionalInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
