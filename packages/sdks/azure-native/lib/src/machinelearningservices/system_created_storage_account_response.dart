// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_resource_id_response.dart';

class const SystemCreatedStorageAccountResponse({
  /// Public blob access allowed
  final pulumi.Input<bool?>? allowBlobPublicAccess,

  /// This is populated once the storage account is created.
  final pulumi.Input<ArmResourceIdResponse?>? armResourceId,

  /// HNS enabled for storage account
  final pulumi.Input<bool?>? storageAccountHnsEnabled,

  /// Name of the storage account
  final pulumi.Input<String?>? storageAccountName,

  /// Allowed values:
  /// "Standard_LRS",
  /// "Standard_GRS",
  /// "Standard_RAGRS",
  /// "Standard_ZRS",
  /// "Standard_GZRS",
  /// "Standard_RAGZRS",
  /// "Premium_LRS",
  /// "Premium_ZRS"
  final pulumi.Input<String?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowBlobPublicAccess': ?allowBlobPublicAccess,
      'armResourceId':
          ?pulumi.Input.mapOptionalInputValue<
            ArmResourceIdResponse,
            Map<String, dynamic>
          >(armResourceId, (value) => value.toMap()),
      'storageAccountHnsEnabled': ?storageAccountHnsEnabled,
      'storageAccountName': ?storageAccountName,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowBlobPublicAccess: pulumi.decodeOptionalInput(
        map['allowBlobPublicAccess'],
        pulumi.decodeBool,
      ),
      armResourceId: pulumi.decodeOptionalObjectInput(
        map['armResourceId'],
        ArmResourceIdResponse.fromMap,
      ),
      storageAccountHnsEnabled: pulumi.decodeOptionalInput(
        map['storageAccountHnsEnabled'],
        pulumi.decodeBool,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
