import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_terraform_config_result.dart';

/// The provider type for the archive package. By default, resources use package-wide configuration
/// settings, however an explicit `Provider` instance may be created and passed during resource
/// construction to achieve fine-grained programmatic control over provider settings. See the
/// [documentation](https://www.pulumi.com/docs/reference/programming-model/#providers) for more information.
class ProviderProvider extends pulumi.ProviderResource {
  /// Creates a new [ProviderProvider].
  /// [name] The Pulumi resource name.
  /// [options] Resource options controlling this resource's behavior.
  ProviderProvider(String name, {pulumi.CustomResourceOptions? options})
    : super(
        'archive',
        name,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(
          version: '0.5.5',
          pluginDownloadURL: 'github://api.github.com/pulumi/pulumi-archive',
        ).merge(options),
      );

  /// This function returns a Terraform config object with terraform-namecased keys,to be used with the Terraform Module Provider.
  Future<ProviderTerraformConfigResult> terraformConfig() async {
    final deployment = pulumi.DeploymentImpl.instance as pulumi.DeploymentImpl;
    final result = await deployment.callWithResult<Map<String, dynamic>>(
      'pulumi:providers:archive/terraformConfig',
      const <String, dynamic>{},
      self: this,
    );
    return ProviderTerraformConfigResult.fromMap(result);
  }
}
