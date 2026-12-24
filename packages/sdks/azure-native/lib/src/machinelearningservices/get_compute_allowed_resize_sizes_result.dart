// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_size_response.dart';

/// Result data returned by getComputeAllowedResizeSizes.
class const GetComputeAllowedResizeSizesResult({
  /// The list of virtual machine sizes supported by AmlCompute.
  final List<VirtualMachineSizeResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualMachineSizeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualMachineSizeResponse.fromMap),
      ),
    );
  }
}
