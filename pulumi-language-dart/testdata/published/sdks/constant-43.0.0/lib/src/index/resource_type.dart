import 'package:pulumi/pulumi.dart' as pulumi;
import 'resource_args.dart';

class ResourceType extends pulumi.CustomResource {
  late final pulumi.Output<int?> count;
  late final pulumi.Output<bool?> flag;
  late final pulumi.Output<String?> kind;
  late final pulumi.Output<double?> ratio;

  /// Creates a new [ResourceType].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ResourceType]. {@macro pulumi_index_resource_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ResourceType(
    String name, {
    ResourceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'constant:index:Resource',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '43.0.0').merge(options),
        ) {
    count = registerOutput<int?>('count');
    flag = registerOutput<bool?>('flag');
    kind = registerOutput<String?>('kind');
    ratio = registerOutput<double?>('ratio');
  }

  /// Creates a typed reference to an existing [ResourceType] resource.
  ResourceType.reference(String urn)
    : super(
        'constant:index:Resource',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    count = registerOutput<int?>('count');
    flag = registerOutput<bool?>('flag');
    kind = registerOutput<String?>('kind');
    ratio = registerOutput<double?>('ratio');
  }
}
