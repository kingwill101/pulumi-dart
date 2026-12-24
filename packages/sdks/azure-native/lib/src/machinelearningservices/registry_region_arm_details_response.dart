// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acr_details_response.dart';
import 'storage_account_details_response.dart';

/// Details for each region the registry is in
class const RegistryRegionArmDetailsResponse({
  /// List of ACR accounts
  final pulumi.Input<List<AcrDetailsResponse>?>? acrDetails,

  /// The location where the registry exists
  final pulumi.Input<String?>? location,

  /// List of storage accounts
  final pulumi.Input<List<StorageAccountDetailsResponse>?>?
  storageAccountDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AcrDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            acrDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AcrDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'storageAccountDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageAccountDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            storageAccountDetails,
            (value) =>
                pulumi.Input.encodeList<
                  StorageAccountDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrDetails: pulumi.decodeOptionalInput(
        map['acrDetails'],
        (value) => pulumi.decodeObjectList(value, AcrDetailsResponse.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      storageAccountDetails: pulumi.decodeOptionalInput(
        map['storageAccountDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageAccountDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
