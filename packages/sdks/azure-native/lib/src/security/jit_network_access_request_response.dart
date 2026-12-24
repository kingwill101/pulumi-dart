// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_network_access_request_virtual_machine_response.dart';

class const JitNetworkAccessRequestResponse({
  /// The justification for making the initiate request
  final pulumi.Input<String?>? justification,

  /// The identity of the person who made the request
  required final pulumi.Input<String> requestor,

  /// The start time of the request in UTC
  required final pulumi.Input<String> startTimeUtc,
  required final pulumi.Input<
    List<JitNetworkAccessRequestVirtualMachineResponse>
  >
  virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'justification': ?justification,
      'requestor': requestor,
      'startTimeUtc': startTimeUtc,
      'virtualMachines':
          pulumi.Input.mapInputValue<
            List<JitNetworkAccessRequestVirtualMachineResponse>,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<
                  JitNetworkAccessRequestVirtualMachineResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        pulumi.decodeString,
      ),
      requestor: pulumi.decodeInput(map['requestor'], pulumi.decodeString),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      virtualMachines: pulumi.decodeInput(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          JitNetworkAccessRequestVirtualMachineResponse.fromMap,
        ),
      ),
    );
  }
}
