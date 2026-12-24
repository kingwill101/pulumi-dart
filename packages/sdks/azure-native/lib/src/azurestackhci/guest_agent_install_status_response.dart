// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Defines the status of a guest agent installation.
class const GuestAgentInstallStatusResponse({
  /// The hybrid machine agent full version.
  required final pulumi.Input<String> agentVersion,

  /// Details about the error state.
  required final pulumi.Input<List<ErrorDetailResponse>> errorDetails,

  /// The time of the last status change.
  required final pulumi.Input<String> lastStatusChange,

  /// The installation status of the hybrid machine agent installation.
  required final pulumi.Input<String> status,

  /// Specifies the VM's unique SMBIOS ID.
  required final pulumi.Input<String> vmUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': agentVersion,
      'errorDetails':
          pulumi.Input.mapInputValue<
            List<ErrorDetailResponse>,
            List<Map<String, dynamic>>
          >(
            errorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastStatusChange': lastStatusChange,
      'status': status,
      'vmUuid': vmUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeInput(
        map['errorDetails'],
        (value) => pulumi.decodeObjectList(value, ErrorDetailResponse.fromMap),
      ),
      lastStatusChange: pulumi.decodeInput(
        map['lastStatusChange'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      vmUuid: pulumi.decodeInput(map['vmUuid'], pulumi.decodeString),
    );
  }
}
