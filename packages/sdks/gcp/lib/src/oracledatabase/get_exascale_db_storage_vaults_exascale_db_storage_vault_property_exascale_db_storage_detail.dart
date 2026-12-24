// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyExascaleDbStorageDetail({
  /// The available storage capacity for the ExascaleDbStorageVault, in gigabytes
  /// (GB).
  required final pulumi.Input<int> availableSizeGbs,

  /// The total storage allocation for the ExascaleDbStorageVault, in gigabytes
  /// (GB).
  required final pulumi.Input<int> totalSizeGbs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableSizeGbs': availableSizeGbs,
      'totalSizeGbs': totalSizeGbs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableSizeGbs: pulumi.decodeInput(
        map['availableSizeGbs'],
        pulumi.decodeInt,
      ),
      totalSizeGbs: pulumi.decodeInput(map['totalSizeGbs'], pulumi.decodeInt),
    );
  }
}
