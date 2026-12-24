// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';

/// The health status of the VM.
class const VirtualMachineHealthStatusResponse({
  /// The health status information for the VM.
  required final pulumi.Input<InstanceViewStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status':
          pulumi.Input.mapInputValue<
            InstanceViewStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeObjectInput(
        map['status'],
        InstanceViewStatusResponse.fromMap,
      ),
    );
  }
}
