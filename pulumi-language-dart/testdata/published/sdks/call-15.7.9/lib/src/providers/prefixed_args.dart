// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_prefixed_args_doc}
/// Arguments for prefixed.
/// {@endtemplate}
/// {@macro pulumi_providers_prefixed_args_doc}
class const PrefixedArgs({
  required final pulumi.Input<pulumi.ProviderResource> self,
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '__self__': self,
      'prefix': prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(map['__self__'], (value) => value as pulumi.ProviderResource),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
