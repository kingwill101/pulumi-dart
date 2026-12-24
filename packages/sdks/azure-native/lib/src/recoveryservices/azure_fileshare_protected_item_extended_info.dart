// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information about Azure File Share backup item.
class const AzureFileshareProtectedItemExtendedInfo({
  /// The oldest backup copy available for this item in the service.
  final pulumi.Input<String?>? oldestRecoveryPoint,

  /// Indicates consistency of policy object and policy applied to this backup item.
  final pulumi.Input<String?>? policyState,

  /// Number of available backup copies associated with this backup item.
  final pulumi.Input<int?>? recoveryPointCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oldestRecoveryPoint': ?oldestRecoveryPoint,
      'policyState': ?policyState,
      'recoveryPointCount': ?recoveryPointCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oldestRecoveryPoint: pulumi.decodeOptionalInput(
        map['oldestRecoveryPoint'],
        pulumi.decodeString,
      ),
      policyState: pulumi.decodeOptionalInput(
        map['policyState'],
        pulumi.decodeString,
      ),
      recoveryPointCount: pulumi.decodeOptionalInput(
        map['recoveryPointCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
