import 'package:pulumi/pulumi.dart' as pulumi;
import 'map_args.dart';

class MapType extends pulumi.CustomResource {
  late final pulumi.Output<Map<String, dynamic>> value;

  /// Creates a new [MapType].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [MapType]. {@macro pulumi_index_map_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  MapType(
    String name, {
    MapArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'large:index:Map',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '4.3.2').merge(options),
        ) {
    value = registerOutput<Map<String, dynamic>>('value', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, dynamic>(); });
  }

  /// Creates a typed reference to an existing [MapType] resource.
  MapType.reference(String urn)
    : super(
        'large:index:Map',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    value = registerOutput<Map<String, dynamic>>('value', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, dynamic>(); });
  }
}
