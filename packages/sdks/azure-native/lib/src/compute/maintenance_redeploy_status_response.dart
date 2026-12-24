// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maintenance Operation Status.
class const MaintenanceRedeployStatusResponse({
  /// True, if customer is allowed to perform Maintenance.
  final pulumi.Input<bool?>? isCustomerInitiatedMaintenanceAllowed,

  /// Message returned for the last Maintenance Operation.
  final pulumi.Input<String?>? lastOperationMessage,

  /// The Last Maintenance Operation Result Code.
  final pulumi.Input<String?>? lastOperationResultCode,

  /// End Time for the Maintenance Window.
  final pulumi.Input<String?>? maintenanceWindowEndTime,

  /// Start Time for the Maintenance Window.
  final pulumi.Input<String?>? maintenanceWindowStartTime,

  /// End Time for the Pre Maintenance Window.
  final pulumi.Input<String?>? preMaintenanceWindowEndTime,

  /// Start Time for the Pre Maintenance Window.
  final pulumi.Input<String?>? preMaintenanceWindowStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCustomerInitiatedMaintenanceAllowed':
          ?isCustomerInitiatedMaintenanceAllowed,
      'lastOperationMessage': ?lastOperationMessage,
      'lastOperationResultCode': ?lastOperationResultCode,
      'maintenanceWindowEndTime': ?maintenanceWindowEndTime,
      'maintenanceWindowStartTime': ?maintenanceWindowStartTime,
      'preMaintenanceWindowEndTime': ?preMaintenanceWindowEndTime,
      'preMaintenanceWindowStartTime': ?preMaintenanceWindowStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCustomerInitiatedMaintenanceAllowed: pulumi.decodeOptionalInput(
        map['isCustomerInitiatedMaintenanceAllowed'],
        pulumi.decodeBool,
      ),
      lastOperationMessage: pulumi.decodeOptionalInput(
        map['lastOperationMessage'],
        pulumi.decodeString,
      ),
      lastOperationResultCode: pulumi.decodeOptionalInput(
        map['lastOperationResultCode'],
        pulumi.decodeString,
      ),
      maintenanceWindowEndTime: pulumi.decodeOptionalInput(
        map['maintenanceWindowEndTime'],
        pulumi.decodeString,
      ),
      maintenanceWindowStartTime: pulumi.decodeOptionalInput(
        map['maintenanceWindowStartTime'],
        pulumi.decodeString,
      ),
      preMaintenanceWindowEndTime: pulumi.decodeOptionalInput(
        map['preMaintenanceWindowEndTime'],
        pulumi.decodeString,
      ),
      preMaintenanceWindowStartTime: pulumi.decodeOptionalInput(
        map['preMaintenanceWindowStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
