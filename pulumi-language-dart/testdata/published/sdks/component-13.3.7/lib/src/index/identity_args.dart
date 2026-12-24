// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'component_callable.dart';

/// {@template pulumi_index_identity_args_doc}
/// Arguments for identity.
/// {@endtemplate}
/// {@macro pulumi_index_identity_args_doc}
class const IdentityArgs({
  required final pulumi.Input<ComponentCallable> self,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '__self__': self,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(map['__self__'], (value) => value as ComponentCallable),
    );
  }
}
