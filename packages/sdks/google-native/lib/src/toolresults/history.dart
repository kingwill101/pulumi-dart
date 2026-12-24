import 'package:pulumi/pulumi.dart' as pulumi;

import 'history_args.dart';

/// Creates a History. The returned History will have the id set. May return any of the following canonical error codes: - PERMISSION_DENIED - if the user is not authorized to write to project - INVALID_ARGUMENT - if the request is malformed - NOT_FOUND - if the containing project does not exist
/// Note - this resource's API doesn't support deletion. When deleted, the resource will persist
/// on Google Cloud even though it will be deleted from Pulumi state.
class History extends pulumi.CustomResource {
  /// A short human-readable (plain text) name to display in the UI. Maximum of 100 characters. - In response: present if set during create. - In create request: optional
  late final pulumi.Output<String> displayName;

  /// A unique identifier within a project for this History. Returns INVALID_ARGUMENT if this field is set or overwritten by the caller. - In response always set - In create request: never set
  late final pulumi.Output<String> historyId;

  /// A name to uniquely identify a history within a project. Maximum of 200 characters. - In response always set - In create request: always set
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// A unique request ID for server to detect duplicated requests. For example, a UUID. Optional, but strongly recommended.
  late final pulumi.Output<String?> requestId;

  /// The platform of the test history. - In response: always set. Returns the platform of the last execution if unknown.
  late final pulumi.Output<String> testPlatform;

  /// Creates a new [History].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [History]. {@macro pulumi_toolresults_v1beta3_history_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  History(
    String name, {
    HistoryArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:toolresults/v1beta3:History',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['project'],
         ).merge(options),
       ) {
    displayName = registerOutput<String>('displayName');
    historyId = registerOutput<String>('historyId');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    testPlatform = registerOutput<String>('testPlatform');
  }

  /// Creates a typed reference to an existing [History] resource.
  History.reference(String urn)
    : super(
        'google-native:toolresults/v1beta3:History',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    displayName = registerOutput<String>('displayName');
    historyId = registerOutput<String>('historyId');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    testPlatform = registerOutput<String>('testPlatform');
  }
}
