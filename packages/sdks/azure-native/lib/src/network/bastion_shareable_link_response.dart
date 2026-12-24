// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmresponse.dart';

/// Bastion Shareable Link.
class const BastionShareableLinkResponse({
  /// The unique Bastion Shareable Link to the virtual machine.
  required final pulumi.Input<String> bsl,

  /// The time when the link was created.
  required final pulumi.Input<String> createdAt,

  /// Optional field indicating the warning or error message related to the vm in case of partial failure.
  required final pulumi.Input<String> message,

  /// Reference of the virtual machine resource.
  required final pulumi.Input<VMResponse> vm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bsl': bsl,
      'createdAt': createdAt,
      'message': message,
      'vm': pulumi.Input.mapInputValue<VMResponse, Map<String, dynamic>>(
        vm,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bsl: pulumi.decodeInput(map['bsl'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      vm: pulumi.decodeObjectInput(map['vm'], VMResponse.fromMap),
    );
  }
}
