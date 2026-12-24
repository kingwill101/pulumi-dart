// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Specifies the guest agent settings for the virtual machine.
class const GuestAgentProfileResponse({
  /// The hybrid machine agent full version.
  required final pulumi.Input<String> agentVersion,

  /// Gets or sets the Public Key provided by the client for enabling guest management.
  final pulumi.Input<String?>? clientPublicKey,

  /// Details about the error state.
  required final pulumi.Input<List<ErrorDetailResponse>> errorDetails,

  /// The time of the last status change.
  required final pulumi.Input<String> lastStatusChange,

  /// Specifies whether any MS SQL instance is discovered on the machine.
  required final pulumi.Input<String> mssqlDiscovered,

  /// The status of the hybrid machine agent.
  required final pulumi.Input<String> status,

  /// Specifies the VM's unique SMBIOS ID.
  required final pulumi.Input<String> vmUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': agentVersion,
      'clientPublicKey': ?clientPublicKey,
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
      'mssqlDiscovered': mssqlDiscovered,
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
      clientPublicKey: pulumi.decodeOptionalInput(
        map['clientPublicKey'],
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
      mssqlDiscovered: pulumi.decodeInput(
        map['mssqlDiscovered'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      vmUuid: pulumi.decodeInput(map['vmUuid'], pulumi.decodeString),
    );
  }
}
