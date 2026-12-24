import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_disk_details_response.dart';
import 'storage_account_details_response.dart';

/// Details of the data to be used for importing data to azure.
class DataImportDetailsResponse {
  /// Account details of the data to be transferred
  final pulumi.Input<dynamic> accountDetails;

  /// Level of the logs to be collected.
  final pulumi.Input<String?>? logCollectionLevel;

  /// Creates a new [DataImportDetailsResponse].
  /// [accountDetails] Account details of the data to be transferred
  /// [logCollectionLevel] Level of the logs to be collected.
  new({required this.accountDetails, pulumi.Input<String?>? logCollectionLevel})
    : logCollectionLevel =
          logCollectionLevel ?? pulumi.Input.fromValue('Error');

  /// Typed view of [accountDetails].
  pulumi.Output<DataImportDetailsResponseAccountDetailsUnion>
  get accountDetailsValue =>
      pulumi.decodeUnionInput<DataImportDetailsResponseAccountDetailsUnion>(
        accountDetails,
        DataImportDetailsResponseAccountDetailsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountDetails': accountDetails,
      'logCollectionLevel': ?logCollectionLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountDetails: pulumi.decodeInput(
        map['accountDetails'],
        (value) => value,
      ),
      logCollectionLevel: pulumi.decodeOptionalInput(
        map['logCollectionLevel'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'dataAccountType' wire property.
sealed class DataImportDetailsResponseAccountDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataImportDetailsResponseAccountDetailsUnion item => item,
    ManagedDiskDetailsResponse item =>
      DataImportDetailsResponseAccountDetailsUnionAsManagedDiskDetailsResponse(
        item,
      ),
    StorageAccountDetailsResponse item =>
      DataImportDetailsResponseAccountDetailsUnionAsStorageAccountDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataImportDetailsResponseAccountDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataImportDetailsResponseAccountDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataAccountType']) {
    'ManagedDisk' =>
      DataImportDetailsResponseAccountDetailsUnionAsManagedDiskDetailsResponse(
        ManagedDiskDetailsResponse.fromMap(map),
      ),
    'StorageAccount' =>
      DataImportDetailsResponseAccountDetailsUnionAsStorageAccountDetailsResponse(
        StorageAccountDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataImportDetailsResponseAccountDetailsUnion discriminator',
    ),
  };
}

final class const DataImportDetailsResponseAccountDetailsUnionAsManagedDiskDetailsResponse(
  final ManagedDiskDetailsResponse value,
) extends DataImportDetailsResponseAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'ManagedDisk',
    ...value.toMap(),
  };
}

final class const DataImportDetailsResponseAccountDetailsUnionAsStorageAccountDetailsResponse(
  final StorageAccountDetailsResponse value,
) extends DataImportDetailsResponseAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'StorageAccount',
    ...value.toMap(),
  };
}
