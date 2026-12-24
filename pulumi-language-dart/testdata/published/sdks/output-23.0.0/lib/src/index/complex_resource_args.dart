// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_complex_resource_args_doc}
/// The set of arguments for ComplexResource.
/// {@endtemplate}
/// {@macro pulumi_index_complex_resource_args_doc}
class const ComplexResourceArgs({
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
