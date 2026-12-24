// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signal_assignment_response.dart';

/// A grouping of signal assignments for a Azure Monitor Workspace
class const AzureMonitorWorkspaceSignalGroupResponse({
  /// Reference to the name of the authentication setting which is used for querying the data source
  required final pulumi.Input<String> authenticationSetting,

  /// Azure Monitor workspace resource ID
  required final pulumi.Input<String> azureMonitorWorkspaceResourceId,

  /// Signal definitions which are assigned to this signal group. All assignments are combined with an OR operator.
  final pulumi.Input<List<SignalAssignmentResponse>?>? signalAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationSetting': authenticationSetting,
      'azureMonitorWorkspaceResourceId': azureMonitorWorkspaceResourceId,
      'signalAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            List<SignalAssignmentResponse>,
            List<Map<String, dynamic>>
          >(
            signalAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  SignalAssignmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationSetting: pulumi.decodeInput(
        map['authenticationSetting'],
        pulumi.decodeString,
      ),
      azureMonitorWorkspaceResourceId: pulumi.decodeInput(
        map['azureMonitorWorkspaceResourceId'],
        pulumi.decodeString,
      ),
      signalAssignments: pulumi.decodeOptionalInput(
        map['signalAssignments'],
        (value) =>
            pulumi.decodeObjectList(value, SignalAssignmentResponse.fromMap),
      ),
    );
  }
}
