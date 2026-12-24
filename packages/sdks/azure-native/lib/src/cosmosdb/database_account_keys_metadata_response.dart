// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_metadata_response.dart';

/// The metadata related to each access key for the given Cosmos DB database account.
class const DatabaseAccountKeysMetadataResponse({
  /// The metadata related to the Primary Read-Write Key for the given Cosmos DB database account.
  required final pulumi.Input<AccountKeyMetadataResponse> primaryMasterKey,

  /// The metadata related to the Primary Read-Only Key for the given Cosmos DB database account.
  required final pulumi.Input<AccountKeyMetadataResponse>
  primaryReadonlyMasterKey,

  /// The metadata related to the Secondary Read-Write Key for the given Cosmos DB database account.
  required final pulumi.Input<AccountKeyMetadataResponse> secondaryMasterKey,

  /// The metadata related to the Secondary Read-Only Key for the given Cosmos DB database account.
  required final pulumi.Input<AccountKeyMetadataResponse>
  secondaryReadonlyMasterKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryMasterKey':
          pulumi.Input.mapInputValue<
            AccountKeyMetadataResponse,
            Map<String, dynamic>
          >(primaryMasterKey, (value) => value.toMap()),
      'primaryReadonlyMasterKey':
          pulumi.Input.mapInputValue<
            AccountKeyMetadataResponse,
            Map<String, dynamic>
          >(primaryReadonlyMasterKey, (value) => value.toMap()),
      'secondaryMasterKey':
          pulumi.Input.mapInputValue<
            AccountKeyMetadataResponse,
            Map<String, dynamic>
          >(secondaryMasterKey, (value) => value.toMap()),
      'secondaryReadonlyMasterKey':
          pulumi.Input.mapInputValue<
            AccountKeyMetadataResponse,
            Map<String, dynamic>
          >(secondaryReadonlyMasterKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryMasterKey: pulumi.decodeObjectInput(
        map['primaryMasterKey'],
        AccountKeyMetadataResponse.fromMap,
      ),
      primaryReadonlyMasterKey: pulumi.decodeObjectInput(
        map['primaryReadonlyMasterKey'],
        AccountKeyMetadataResponse.fromMap,
      ),
      secondaryMasterKey: pulumi.decodeObjectInput(
        map['secondaryMasterKey'],
        AccountKeyMetadataResponse.fromMap,
      ),
      secondaryReadonlyMasterKey: pulumi.decodeObjectInput(
        map['secondaryReadonlyMasterKey'],
        AccountKeyMetadataResponse.fromMap,
      ),
    );
  }
}
