// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters for Operational-Tier DataStore
class const AzureOperationalStoreParametersResponse({
  /// type of datastore; Operational/Vault/Archive
  required final pulumi.Input<String> dataStoreType,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'AzureOperationalStoreParameters'.
  required final pulumi.Input<String> objectType,

  /// Gets or sets the Snapshot Resource Group Uri.
  final pulumi.Input<String?>? resourceGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreType': dataStoreType,
      'objectType': objectType,
      'resourceGroupId': ?resourceGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreType: pulumi.decodeInput(
        map['dataStoreType'],
        pulumi.decodeString,
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      resourceGroupId: pulumi.decodeOptionalInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
