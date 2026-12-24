// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreTestingPlanRecoveryPointSelection({
  /// Algorithm used for selecting recovery points. Valid values are `RANDOM_WITHIN_WINDOW` and `LATEST_WITHIN_WINDOW`.
  required final pulumi.Input<String> algorithm,

  /// Backup vaults to exclude from the recovery point selection. Each value must be a valid AWS ARN for a backup vault or `*` to exclude all backup vaults.
  final pulumi.Input<List<String>?>? excludeVaults,

  /// Backup vaults to include in the recovery point selection. Each value must be a valid AWS ARN for a backup vault or `*` to include all backup vaults.
  required final pulumi.Input<List<String>> includeVaults,

  /// Types of recovery points to include in the selection. Valid values are `CONTINUOUS` and `SNAPSHOT`.
  required final pulumi.Input<List<String>> recoveryPointTypes,

  /// Number of days within which the recovery points should be selected. Must be a value between 1 and 365.
  final pulumi.Input<int?>? selectionWindowDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'excludeVaults': ?excludeVaults,
      'includeVaults': includeVaults,
      'recoveryPointTypes': recoveryPointTypes,
      'selectionWindowDays': ?selectionWindowDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      excludeVaults: pulumi.decodeOptionalInput(
        map['excludeVaults'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeVaults: pulumi.decodeInput(
        map['includeVaults'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recoveryPointTypes: pulumi.decodeInput(
        map['recoveryPointTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectionWindowDays: pulumi.decodeOptionalInput(
        map['selectionWindowDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
