// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm.dart';

/// Bastion Shareable Link.
class const BastionShareableLink({
  /// Reference of the virtual machine resource.
  required final pulumi.Input<VM> vm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vm': pulumi.Input.mapInputValue<VM, Map<String, dynamic>>(
        vm,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(vm: pulumi.decodeObjectInput(map['vm'], VM.fromMap));
  }
}
