import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_dialogflow_v2beta1_args.dart';

/// Creates an agent version. The new version points to the agent instance in the "default" environment.
/// Auto-naming is currently not supported for this resource.
class VersionDialogflowV2beta1 extends pulumi.CustomResource {
  /// The creation time of this version. This field is read-only, i.e., it cannot be set by create and update methods.
  late final pulumi.Output<String> createTime;

  /// Optional. The developer-provided description of this version.
  late final pulumi.Output<String> description;
  late final pulumi.Output<String> location;

  /// The unique identifier of this agent version. Supported formats: - `projects//agent/versions/` - `projects//locations//agent/versions/`
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// The status of this version. This field is read-only and cannot be set by create and update methods.
  late final pulumi.Output<String> status;

  /// The sequential number of this version. This field is read-only which means it cannot be set by create and update methods.
  late final pulumi.Output<int> versionNumber;

  /// Creates a new [VersionDialogflowV2beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VersionDialogflowV2beta1]. {@macro pulumi_dialogflow_v2beta1_version_dialogflow_v2beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VersionDialogflowV2beta1(
    String name, {
    VersionDialogflowV2beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:dialogflow/v2beta1:Version',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    status = registerOutput<String>('status');
    versionNumber = registerOutput<int>('versionNumber');
  }

  /// Creates a typed reference to an existing [VersionDialogflowV2beta1] resource.
  VersionDialogflowV2beta1.reference(String urn)
    : super(
        'google-native:dialogflow/v2beta1:Version',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    status = registerOutput<String>('status');
    versionNumber = registerOutput<int>('versionNumber');
  }
}
