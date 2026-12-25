import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_labels_args.dart';
import 'project_labels_state.dart';

class ProjectLabels extends pulumi.CustomResource {
  /// The project's labels, replacing any it has. Each is 1 to 36 letters and digits, and a project can have up to 1000. An empty set removes them all.
  late final pulumi.Output<List<String>> labels;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Creates a new [ProjectLabels].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectLabels]. {@macro pulumi_index_project_labels_project_labels_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectLabels(
    String name, {
    ProjectLabelsArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectLabels:ProjectLabels',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
  }

  /// Gets an existing [ProjectLabels] resource's state with the given [name] and [id].
  static ProjectLabels get(
    String name,
    pulumi.Input<String> id, {
    ProjectLabelsState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectLabels._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectLabels._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectLabels:ProjectLabels',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
  }

  /// Creates a typed reference to an existing [ProjectLabels] resource.
  ProjectLabels.reference(String urn)
    : super(
        'appwrite:index/projectLabels:ProjectLabels',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
  }
}
