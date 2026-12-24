import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_disk_details.dart';
import 'storage_account_details.dart';
import 'transfer_configuration.dart';

/// Details of the data to be used for exporting data from azure.
class DataExportDetails {
  /// Account details of the data to be transferred
  final pulumi.Input<dynamic> accountDetails;

  /// Level of the logs to be collected.
  final pulumi.Input<dynamic>? logCollectionLevel;

  /// Configuration for the data transfer.
  final pulumi.Input<TransferConfiguration> transferConfiguration;

  /// Creates a new [DataExportDetails].
  /// [accountDetails] Account details of the data to be transferred
  /// [logCollectionLevel] Level of the logs to be collected.
  /// [transferConfiguration] Configuration for the data transfer.
  new({
    required this.accountDetails,
    pulumi.Input<dynamic>? logCollectionLevel,
    required this.transferConfiguration,
  }) : logCollectionLevel =
           logCollectionLevel ?? pulumi.Input.fromValue('Error');

  /// Typed view of [accountDetails].
  pulumi.Output<DataExportDetailsAccountDetailsUnion> get accountDetailsValue =>
      pulumi.decodeUnionInput<DataExportDetailsAccountDetailsUnion>(
        accountDetails,
        DataExportDetailsAccountDetailsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountDetails': accountDetails,
      'logCollectionLevel': ?logCollectionLevel,
      'transferConfiguration':
          pulumi.Input.mapInputValue<
            TransferConfiguration,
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
        (value) => value,
      ),
      transferConfiguration: pulumi.decodeObjectInput(
        map['transferConfiguration'],
        TransferConfiguration.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'dataAccountType' wire property.
sealed class DataExportDetailsAccountDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataExportDetailsAccountDetailsUnion item => item,
    ManagedDiskDetails item =>
      DataExportDetailsAccountDetailsUnionAsManagedDiskDetails(item),
    StorageAccountDetails item =>
      DataExportDetailsAccountDetailsUnionAsStorageAccountDetails(item),
    Map map => pulumi.decodeObject(
      map,
      DataExportDetailsAccountDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataExportDetailsAccountDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataAccountType']) {
    'ManagedDisk' => DataExportDetailsAccountDetailsUnionAsManagedDiskDetails(
      ManagedDiskDetails.fromMap(map),
    ),
    'StorageAccount' =>
      DataExportDetailsAccountDetailsUnionAsStorageAccountDetails(
        StorageAccountDetails.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataExportDetailsAccountDetailsUnion discriminator',
    ),
  };
}

final class const DataExportDetailsAccountDetailsUnionAsManagedDiskDetails(
  final ManagedDiskDetails value,
) extends DataExportDetailsAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'ManagedDisk',
    ...value.toMap(),
  };
}

final class const DataExportDetailsAccountDetailsUnionAsStorageAccountDetails(
  final StorageAccountDetails value,
) extends DataExportDetailsAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'StorageAccount',
    ...value.toMap(),
  };
}
