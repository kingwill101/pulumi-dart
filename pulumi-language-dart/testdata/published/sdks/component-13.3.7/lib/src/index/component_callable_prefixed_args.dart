// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_component_callable_prefixed_args_doc}
/// Arguments for ComponentCallable.prefixed.
/// {@endtemplate}
/// {@macro pulumi_index_component_callable_prefixed_args_doc}
class const ComponentCallablePrefixedArgs({
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
