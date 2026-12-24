import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_disk_details.dart';
import 'storage_account_details.dart';

/// Details of the data to be used for importing data to azure.
class DataImportDetails {
  /// Account details of the data to be transferred
  final pulumi.Input<dynamic> accountDetails;

  /// Level of the logs to be collected.
  final pulumi.Input<dynamic>? logCollectionLevel;

  /// Creates a new [DataImportDetails].
  /// [accountDetails] Account details of the data to be transferred
  /// [logCollectionLevel] Level of the logs to be collected.
  new({required this.accountDetails, pulumi.Input<dynamic>? logCollectionLevel})
    : logCollectionLevel =
          logCollectionLevel ?? pulumi.Input.fromValue('Error');

  /// Typed view of [accountDetails].
  pulumi.Output<DataImportDetailsAccountDetailsUnion> get accountDetailsValue =>
      pulumi.decodeUnionInput<DataImportDetailsAccountDetailsUnion>(
        accountDetails,
        DataImportDetailsAccountDetailsUnion.fromValue,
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
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'dataAccountType' wire property.
sealed class DataImportDetailsAccountDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataImportDetailsAccountDetailsUnion item => item,
    ManagedDiskDetails item =>
      DataImportDetailsAccountDetailsUnionAsManagedDiskDetails(item),
    StorageAccountDetails item =>
      DataImportDetailsAccountDetailsUnionAsStorageAccountDetails(item),
    Map map => pulumi.decodeObject(
      map,
      DataImportDetailsAccountDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataImportDetailsAccountDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataAccountType']) {
    'ManagedDisk' => DataImportDetailsAccountDetailsUnionAsManagedDiskDetails(
      ManagedDiskDetails.fromMap(map),
    ),
    'StorageAccount' =>
      DataImportDetailsAccountDetailsUnionAsStorageAccountDetails(
        StorageAccountDetails.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataImportDetailsAccountDetailsUnion discriminator',
    ),
  };
}

final class const DataImportDetailsAccountDetailsUnionAsManagedDiskDetails(
  final ManagedDiskDetails value,
) extends DataImportDetailsAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'ManagedDisk',
    ...value.toMap(),
  };
}

final class const DataImportDetailsAccountDetailsUnionAsStorageAccountDetails(
  final StorageAccountDetails value,
) extends DataImportDetailsAccountDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'dataAccountType': 'StorageAccount',
    ...value.toMap(),
  };
}
