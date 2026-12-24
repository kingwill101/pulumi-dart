import 'package:pulumi/pulumi.dart' as pulumi;
import 'provider_args.dart';

/// Docs is the provider for docs, configured via someConfig.
class ProviderProvider extends pulumi.ProviderResource {
  /// A configuration value for Docs.
  late final pulumi.Output<String?> someConfig;

  /// Creates a new [ProviderProvider].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProviderProvider]. {@macro pulumi_providers_provider_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProviderProvider(
    String name, {
    ProviderArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'docs',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '28.0.0').merge(options),
        ) {
    someConfig = registerOutput<String?>('someConfig');
  }
}
