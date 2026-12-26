import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_prefs_args.dart';
import 'project_prefs_state.dart';

class ProjectPrefs extends pulumi.CustomResource {
  /// The preferences, as a JSON-encoded object, replacing any the project has. Use jsonencode to write it and jsondecode to read it. Keys are compared in any order and 1.0 equals 1, as Appwrite stores them. Appwrite stores at most 64 kB of JSON. `"{}"` removes every preference.
  late final pulumi.Output<String> prefs;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Creates a new [ProjectPrefs].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectPrefs]. {@macro pulumi_index_project_prefs_project_prefs_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectPrefs(
    String name, {
    ProjectPrefsArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectPrefs:ProjectPrefs',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
  }

  /// Gets an existing [ProjectPrefs] resource's state with the given [name] and [id].
  static ProjectPrefs get(
    String name,
    pulumi.Input<String> id, {
    ProjectPrefsState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectPrefs._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectPrefs._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectPrefs:ProjectPrefs',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
  }

  /// Creates a typed reference to an existing [ProjectPrefs] resource.
  ProjectPrefs.reference(String urn)
    : super(
        'appwrite:index/projectPrefs:ProjectPrefs',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    prefs = registerOutput<String>('prefs');
    projectId = registerOutput<String>('projectId');
  }
}
