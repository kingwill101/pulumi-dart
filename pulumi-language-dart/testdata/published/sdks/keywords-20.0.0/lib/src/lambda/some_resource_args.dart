// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_some_resource_args_doc}
/// The set of arguments for SomeResource.
/// {@endtemplate}
/// {@macro pulumi_lambda_some_resource_args_doc}
class const SomeResourceArgs({
  required final pulumi.Input<String> builtins,
  required final pulumi.Input<String> lambda,
  required final pulumi.Input<String> property,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtins': builtins,
      'lambda': lambda,
      'property': property,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtins: pulumi.decodeInput(map['builtins'], pulumi.decodeString),
      lambda: pulumi.decodeInput(map['lambda'], pulumi.decodeString),
      property: pulumi.decodeInput(map['property'], pulumi.decodeString),
    );
  }
}
