// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_network_access_request_port.dart';

class const JitNetworkAccessRequestVirtualMachine({
  /// Resource ID of the virtual machine that is linked to this policy
  required final pulumi.Input<String> id,

  /// The ports that were opened for the virtual machine
  required final pulumi.Input<List<JitNetworkAccessRequestPort>> ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ports':
          pulumi.Input.mapInputValue<
            List<JitNetworkAccessRequestPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  JitNetworkAccessRequestPort,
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
        (value) =>
            pulumi.decodeObjectList(value, JitNetworkAccessRequestPort.fromMap),
      ),
    );
  }
}
