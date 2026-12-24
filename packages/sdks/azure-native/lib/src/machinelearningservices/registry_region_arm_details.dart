// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acr_details.dart';
import 'storage_account_details.dart';

/// Details for each region the registry is in
class const RegistryRegionArmDetails({
  /// List of ACR accounts
  final pulumi.Input<List<AcrDetails>?>? acrDetails,

  /// The location where the registry exists
  final pulumi.Input<String?>? location,

  /// List of storage accounts
  final pulumi.Input<List<StorageAccountDetails>?>? storageAccountDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AcrDetails>,
            List<Map<String, dynamic>>
          >(
            acrDetails,
            (value) =>
                pulumi.Input.encodeList<AcrDetails, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'storageAccountDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageAccountDetails>,
            List<Map<String, dynamic>>
          >(
            storageAccountDetails,
            (value) =>
                pulumi.Input.encodeList<
                  StorageAccountDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrDetails: pulumi.decodeOptionalInput(
        map['acrDetails'],
        (value) => pulumi.decodeObjectList(value, AcrDetails.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      storageAccountDetails: pulumi.decodeOptionalInput(
        map['storageAccountDetails'],
        (value) =>
            pulumi.decodeObjectList(value, StorageAccountDetails.fromMap),
      ),
    );
  }
}
