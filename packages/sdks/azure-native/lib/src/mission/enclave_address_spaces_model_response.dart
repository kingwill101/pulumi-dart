// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Enclave Address Spaces
class const EnclaveAddressSpacesModelResponse({
  /// Enclave Address Space
  final pulumi.Input<String?>? enclaveAddressSpace,

  /// Managed Address Space
  final pulumi.Input<String?>? managedAddressSpace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enclaveAddressSpace': ?enclaveAddressSpace,
      'managedAddressSpace': ?managedAddressSpace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enclaveAddressSpace: pulumi.decodeOptionalInput(
        map['enclaveAddressSpace'],
        pulumi.decodeString,
      ),
      managedAddressSpace: pulumi.decodeOptionalInput(
        map['managedAddressSpace'],
        pulumi.decodeString,
      ),
    );
  }
}
