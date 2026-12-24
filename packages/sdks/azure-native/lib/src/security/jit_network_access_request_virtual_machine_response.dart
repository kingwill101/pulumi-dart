// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_network_access_request_port_response.dart';

class const JitNetworkAccessRequestVirtualMachineResponse({
  /// Resource ID of the virtual machine that is linked to this policy
  required final pulumi.Input<String> id,

  /// The ports that were opened for the virtual machine
  required final pulumi.Input<List<JitNetworkAccessRequestPortResponse>> ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ports':
          pulumi.Input.mapInputValue<
            List<JitNetworkAccessRequestPortResponse>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  JitNetworkAccessRequestPortResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          JitNetworkAccessRequestPortResponse.fromMap,
        ),
      ),
    );
  }
}
