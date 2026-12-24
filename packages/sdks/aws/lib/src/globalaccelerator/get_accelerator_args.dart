// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_globalaccelerator_get_accelerator_get_accelerator_args_doc}
/// Arguments for getAccelerator.
/// {@endtemplate}
/// {@macro pulumi_globalaccelerator_get_accelerator_get_accelerator_args_doc}
class const GetAcceleratorArgs({
  /// Full ARN of the Global Accelerator.
  final pulumi.Input<String?>? arn,

  /// Unique name of the Global Accelerator.
  ///
  /// &gt; **NOTE:** When both `arn` and `name` are specified, `arn` takes precedence.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': ?arn, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
