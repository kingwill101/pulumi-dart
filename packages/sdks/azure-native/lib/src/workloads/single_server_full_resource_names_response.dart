// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_resource_names_response.dart';

/// The resource name object where the specified values will be full resource names of the corresponding resources in a single server SAP system.
class const SingleServerFullResourceNamesResponse({
  /// The pattern type to be used for resource naming.
  /// Expected value is 'FullResourceName'.
  required final pulumi.Input<String> namingPatternType,

  /// The resource names object for virtual machine and related resources.
  final pulumi.Input<VirtualMachineResourceNamesResponse?>? virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namingPatternType': namingPatternType,
      'virtualMachine':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineResourceNamesResponse,
            Map<String, dynamic>
          >(virtualMachine, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namingPatternType: pulumi.decodeInput(
        map['namingPatternType'],
        pulumi.decodeString,
      ),
      virtualMachine: pulumi.decodeOptionalObjectInput(
        map['virtualMachine'],
        VirtualMachineResourceNamesResponse.fromMap,
      ),
    );
  }
}
