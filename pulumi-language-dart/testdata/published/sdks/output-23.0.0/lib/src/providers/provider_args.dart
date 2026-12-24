// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  final pulumi.Input<bool?>? elideUnknowns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elideUnknowns': ?elideUnknowns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elideUnknowns: pulumi.decodeOptionalInput(map['elideUnknowns'], pulumi.decodeBool),
    );
  }
}
