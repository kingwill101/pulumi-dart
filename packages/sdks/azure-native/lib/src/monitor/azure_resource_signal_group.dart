// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signal_assignment.dart';

/// A grouping of signal assignments for an Azure resource
class const AzureResourceSignalGroup({
  /// Reference to the name of the authentication setting which is used for querying the data source
  required final pulumi.Input<String> authenticationSetting,

  /// Azure resource ID
  required final pulumi.Input<String> azureResourceId,

  /// Signal definitions which are assigned to this signal group. All assignments are combined with an OR operator.
  final pulumi.Input<List<SignalAssignment>?>? signalAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationSetting': authenticationSetting,
      'azureResourceId': azureResourceId,
      'signalAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            List<SignalAssignment>,
            List<Map<String, dynamic>>
          >(
            signalAssignments,
            (value) =>
                pulumi.Input.encodeList<SignalAssignment, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationSetting: pulumi.decodeInput(
        map['authenticationSetting'],
        pulumi.decodeString,
      ),
      azureResourceId: pulumi.decodeInput(
        map['azureResourceId'],
        pulumi.decodeString,
      ),
      signalAssignments: pulumi.decodeOptionalInput(
        map['signalAssignments'],
        (value) => pulumi.decodeObjectList(value, SignalAssignment.fromMap),
      ),
    );
  }
}
