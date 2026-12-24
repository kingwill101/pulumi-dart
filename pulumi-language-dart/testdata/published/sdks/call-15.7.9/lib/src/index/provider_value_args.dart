// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'custom.dart';

/// {@template pulumi_index_provider_value_args_doc}
/// Arguments for providerValue.
/// {@endtemplate}
/// {@macro pulumi_index_provider_value_args_doc}
class const ProviderValueArgs({
  required final pulumi.Input<Custom> self,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '__self__': self,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(map['__self__'], (value) => value as Custom),
    );
  }
}
