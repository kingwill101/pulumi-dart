import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_mock_phone_args.dart';
import 'project_mock_phone_state.dart';

class ProjectMockPhone extends pulumi.CustomResource {
  /// When the mock number was added.
  late final pulumi.Output<String> createdAt;

  /// The phone number in E.164 format, such as `+15555550100`. Changing this forces a new resource to be created.
  late final pulumi.Output<String> number;

  /// The six-digit code that signs in with this number.
  late final pulumi.Output<String> otp;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// When the mock number's code was last changed.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [ProjectMockPhone].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectMockPhone]. {@macro pulumi_index_project_mock_phone_project_mock_phone_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectMockPhone(
    String name, {
    ProjectMockPhoneArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectMockPhone:ProjectMockPhone',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['otp'],
       ) {
    createdAt = registerOutput<String>('createdAt');
    number = registerOutput<String>('number');
    otp = registerOutput<String>('otp', isSecret: true);
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [ProjectMockPhone] resource's state with the given [name] and [id].
  static ProjectMockPhone get(
    String name,
    pulumi.Input<String> id, {
    ProjectMockPhoneState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectMockPhone._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectMockPhone._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectMockPhone:ProjectMockPhone',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    number = registerOutput<String>('number');
    otp = registerOutput<String>('otp', isSecret: true);
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [ProjectMockPhone] resource.
  ProjectMockPhone.reference(String urn)
    : super(
        'appwrite:index/projectMockPhone:ProjectMockPhone',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['otp'],
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    number = registerOutput<String>('number');
    otp = registerOutput<String>('otp', isSecret: true);
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
