import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_args.dart';
import 'provider_terraform_config_result.dart';

/// The provider type for the appwrite package. By default, resources use package-wide configuration
/// settings, however an explicit `Provider` instance may be created and passed during resource
/// construction to achieve fine-grained programmatic control over provider settings. See the
/// [documentation](https://www.pulumi.com/docs/reference/programming-model/#providers) for more information.
class ProviderProvider extends pulumi.ProviderResource {
  /// The project API key used for project-scoped resources. Can also be set with the APPWRITE_API_KEY environment variable.
  late final pulumi.Output<String?> apiKey;

  /// The Appwrite API endpoint (e.g. https://cloud.appwrite.io/v1). Can also be set with the APPWRITE_ENDPOINT environment variable.
  late final pulumi.Output<String?> endpoint;

  /// The organization API key used for organization-scoped resources and project API key management. Defaults to apiKey for backwards compatibility. Can also be set with the APPWRITE_ORGANIZATION_API_KEY environment variable.
  late final pulumi.Output<String?> organizationApiKey;

  /// The default Appwrite organization ID for organization-scoped resources. Can also be set with the APPWRITE_ORGANIZATION_ID environment variable. Can be overridden per-resource.
  late final pulumi.Output<String?> organizationId;

  /// The default Appwrite project ID for all resources. Can also be set with the APPWRITE_PROJECT_ID environment variable. Can be overridden per-resource.
  late final pulumi.Output<String?> projectId;

  /// Creates a new [ProviderProvider].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProviderProvider]. {@macro pulumi_providers_provider_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProviderProvider(
    String name, {
    ProviderArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['apiKey', 'organizationApiKey'],
       ) {
    apiKey = registerOutput<String?>('apiKey', isSecret: true);
    endpoint = registerOutput<String?>('endpoint');
    organizationApiKey = registerOutput<String?>(
      'organizationApiKey',
      isSecret: true,
    );
    organizationId = registerOutput<String?>('organizationId');
    projectId = registerOutput<String?>('projectId');
  }

  /// This function returns a Terraform config object with terraform-namecased keys,to be used with the Terraform Module Provider.
  Future<ProviderTerraformConfigResult> terraformConfig() async {
    final deployment = pulumi.DeploymentImpl.instance as pulumi.DeploymentImpl;
    final result = await deployment.callWithResult<Map<String, dynamic>>(
      'pulumi:providers:appwrite/terraformConfig',
      const <String, dynamic>{},
      self: this,
    );
    return ProviderTerraformConfigResult.fromMap(result);
  }
}
