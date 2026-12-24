// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExascaleDatabaseStorageVaultHighCapacityDatabaseStorage({
  /// Available size in gigabytes.
  final pulumi.Input<int?>? availableSizeInGb,

  /// Total capacity in gigabytes. Changing this forces a new Exadata Database Storage Vault to be created.
  required final pulumi.Input<int> totalSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableSizeInGb': ?availableSizeInGb,
      'totalSizeInGb': totalSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableSizeInGb: pulumi.decodeOptionalInput(
        map['availableSizeInGb'],
        pulumi.decodeInt,
      ),
      totalSizeInGb: pulumi.decodeInput(map['totalSizeInGb'], pulumi.decodeInt),
    );
  }
}
