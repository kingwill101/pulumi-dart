import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_disk_details_response.dart';
import 'storage_account_details_response.dart';
import 'transfer_configuration_response.dart';

/// Details of the data to be used for exporting data from azure.
class DataExportDetailsResponse {
  /// Account details of the data to be transferred
  final pulumi.Input<dynamic> accountDetails;

  /// Level of the logs to be collected.
  final pulumi.Input<String?>? logCollectionLevel;

  /// Configuration for the data transfer.
  final pulumi.Input<TransferConfigurationResponse> transferConfiguration;

  /// Creates a new [DataExportDetailsResponse].
  /// [accountDetails] Account details of the data to be transferred
  /// [logCollectionLevel] Level of the logs to be collected.
  /// [transferConfiguration] Configuration for the data transfer.
  new({
    required this.accountDetails,
    pulumi.Input<String?>? logCollectionLevel,
    required this.transferConfiguration,
  }) : logCollectionLevel =
           logCollectionLevel ?? pulumi.Input.fromValue('Error');

  /// Typed view of [accountDetails].
  pulumi.Output<DataExportDetailsResponseAccountDetailsUnion>
  get accountDetailsValue =>
      pulumi.decodeUnionInput<DataExportDetailsResponseAccountDetailsUnion>(
        accountDetails,
        DataExportDetailsResponseAccountDetailsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountDetails': accountDetails,
      'logCollectionLevel': ?logCollectionLevel,
      'transferConfiguration':
          pulumi.Input.mapInputValue<
            TransferConfigurationResponse,
            Map<String, dynamic>
          >(transferConfiguration, (value) => value.toMap()),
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
      transferConfiguration: pulumi.decodeObjectInput(
        map['transferConfiguration'],
        TransferConfigurationResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'dataAccountType' wire property.
sealed class DataExportDetailsResponseAccountDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataExportDetailsResponseAccountDetailsUnion item => item,
    ManagedDiskDetailsResponse item =>
      DataExportDetailsResponseAccountDetailsUnionAsManagedDiskDetailsResponse(
        item,
      ),
    StorageAccountDetailsResponse item =>
      DataExportDetailsResponseAccountDetailsUnionAsStorageAccountDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataExportDetailsResponseAccountDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataExportDetailsResponseAccountDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataAccountType']) {
    'ManagedDisk' =>
      DataExportDetailsResponseAccountDetailsUnionAsManagedDiskDetailsResponse(
        ManagedDiskDetailsResponse.fromMap(map),
      ),
    'StorageAccount' =>
      DataExportDetailsResponseAccountDetailsUnionAsStorageAccountDetailsResponse(
        StorageAccountDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataExportDetailsResponseAccountDetailsUnion discriminator',
    ),
  };
}

final class const DataExportDetailsResponseAccountDetailsUnionAsManagedDiskDetailsResponse(
  final ManagedDiskDetailsResponse value,
) extends DataExportDetailsResponseAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'ManagedDisk',
    ...value.toMap(),
  };
}

final class const DataExportDetailsResponseAccountDetailsUnionAsStorageAccountDetailsResponse(
  final StorageAccountDetailsResponse value,
) extends DataExportDetailsResponseAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'StorageAccount',
    ...value.toMap(),
  };
}
