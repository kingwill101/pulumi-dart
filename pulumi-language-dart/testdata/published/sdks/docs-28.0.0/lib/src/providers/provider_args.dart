// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class ProviderArgs {
  /// A configuration value for Docs.
  final pulumi.Input<String?>? someConfig;

  /// Creates a new [ProviderArgs].
  /// [someConfig] A configuration value for Docs.
  const ProviderArgs({
    this.someConfig,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'someConfig': ?someConfig,
    };
  }

  factory ProviderArgs.fromMap(Map<String, dynamic> map) {
    return ProviderArgs(
      someConfig: (() { final guardedValue = map['someConfig']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
