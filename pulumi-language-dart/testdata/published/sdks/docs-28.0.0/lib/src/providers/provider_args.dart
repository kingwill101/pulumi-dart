// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// A configuration value for Docs.
  final pulumi.Input<String?>? someConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'someConfig': ?someConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      someConfig: pulumi.decodeOptionalInput(map['someConfig'], pulumi.decodeString),
    );
  }
}
