import 'package:pulumi/pulumi.dart' as pulumi;
import 'asset_file_args.dart';
import 'asset_file_content.dart';
import 'asset_file_state.dart';

/// Manages a file within an AWS DevOps Agent Asset.
///
/// &gt; **Note:** `metadata` is an input retained in Terraform state. Terraform does not detect out-of-band changes to it. `metadataActual` exposes the current metadata returned by AWS. Import cannot recover the original metadata input.
///
/// &gt; **Note:** Terraform serializes its own writes to files in the same asset. Concurrent writes to the same asset from outside a single Terraform run can cause AWS to drop a file from the asset's latest version.
///
/// ## Example Usage
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import an asset file using its Agent Space ID, asset ID, and path separated by commas. For example:
///
/// ```sh
/// $ pulumi import aws:devopsagent/assetFile:AssetFile example 12345678-1234-1234-1234-123456789012,87654321-4321-4321-4321-210987654321,references/runbook.md
/// ```
class AssetFile extends pulumi.CustomResource {
  /// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  late final pulumi.Output<String> agentSpaceId;
  /// Identifier of the asset containing the file. Changing this value requires replacement.
  late final pulumi.Output<String> assetId;
  /// File content. Exactly one block is required. See `content` Block below.
  late final pulumi.Output<AssetFileContent> content;
  /// Creation timestamp in RFC 3339 format.
  late final pulumi.Output<String> createdAt;
  /// JSON document describing the file. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS.
  late final pulumi.Output<String?> metadata;
  /// Full JSON metadata returned by AWS, including retained fields and service-provided defaults.
  late final pulumi.Output<String> metadataActual;
  /// Path of the file within the asset. Changing this value requires replacement.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> path;
  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Last update timestamp in RFC 3339 format.
  late final pulumi.Output<String> updatedAt;
  /// Asset version the file belongs to.
  late final pulumi.Output<int> version;

  /// Creates a new [AssetFile].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AssetFile]. {@macro pulumi_devopsagent_asset_file_asset_file_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AssetFile(
    String name, {
    AssetFileArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:devopsagent/assetFile:AssetFile',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    agentSpaceId = registerOutput<String>('agentSpaceId');
    assetId = registerOutput<String>('assetId');
    content = registerOutput<AssetFileContent>('content', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return AssetFileContent.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    createdAt = registerOutput<String>('createdAt');
    metadata = registerOutput<String?>('metadata');
    metadataActual = registerOutput<String>('metadataActual');
    path = registerOutput<String>('path');
    region = registerOutput<String>('region');
    updatedAt = registerOutput<String>('updatedAt');
    version = registerOutput<int>('version');
  }

  /// Gets an existing [AssetFile] resource's state with the given [name] and [id].
  static AssetFile get(
    String name,
    pulumi.Input<String> id, {
    AssetFileState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AssetFile._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AssetFile._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:devopsagent/assetFile:AssetFile',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    agentSpaceId = registerOutput<String>('agentSpaceId');
    assetId = registerOutput<String>('assetId');
    content = registerOutput<AssetFileContent>('content', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return AssetFileContent.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    createdAt = registerOutput<String>('createdAt');
    metadata = registerOutput<String?>('metadata');
    metadataActual = registerOutput<String>('metadataActual');
    path = registerOutput<String>('path');
    region = registerOutput<String>('region');
    updatedAt = registerOutput<String>('updatedAt');
    version = registerOutput<int>('version');
  }

  /// Creates a typed reference to an existing [AssetFile] resource.
  AssetFile.reference(String urn)
    : super(
        'aws:devopsagent/assetFile:AssetFile',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    agentSpaceId = registerOutput<String>('agentSpaceId');
    assetId = registerOutput<String>('assetId');
    content = registerOutput<AssetFileContent>('content', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return AssetFileContent.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    createdAt = registerOutput<String>('createdAt');
    metadata = registerOutput<String?>('metadata');
    metadataActual = registerOutput<String>('metadataActual');
    path = registerOutput<String>('path');
    region = registerOutput<String>('region');
    updatedAt = registerOutput<String>('updatedAt');
    version = registerOutput<int>('version');
  }
}
