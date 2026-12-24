// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_configurer_args_doc}
/// The set of arguments for Configurer.
/// {@endtemplate}
/// {@macro pulumi_index_configurer_args_doc}
class const ConfigurerArgs({
  required final pulumi.Input<String> providerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providerConfig': providerConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerConfig: pulumi.decodeInput(map['providerConfig'], pulumi.decodeString),
    );
  }
}
