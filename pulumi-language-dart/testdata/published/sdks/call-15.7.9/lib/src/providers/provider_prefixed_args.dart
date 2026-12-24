// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_prefixed_args_doc}
/// Arguments for Provider.prefixed.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_prefixed_args_doc}
class const ProviderPrefixedArgs({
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
