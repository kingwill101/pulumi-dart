import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_connector_args.dart';

/// Creates a new CustomConnector in a given project and location.
/// Auto-naming is currently not supported for this resource.
class CustomConnector extends pulumi.CustomResource {
  /// Created time.
  late final pulumi.Output<String> createTime;

  /// Required. Identifier to assign to the CreateCustomConnector. Must be unique within scope of the parent resource.
  late final pulumi.Output<String> customConnectorId;

  /// Type of the custom connector.
  late final pulumi.Output<String> customConnectorType;

  /// Optional. Description of the resource.
  late final pulumi.Output<String> description;

  /// Optional. Display name.
  late final pulumi.Output<String> displayName;

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  late final pulumi.Output<Map<String, String>> labels;

  /// Launch stage.
  late final pulumi.Output<String> launchStage;

  /// Optional. Logo of the resource.
  late final pulumi.Output<String> logo;

  /// Identifier. Resource name of the CustomConnector. Format: projects/{project}/locations/{location}/customConnectors/{connector}
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Updated time.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [CustomConnector].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CustomConnector]. {@macro pulumi_connectors_v1_custom_connector_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CustomConnector(
    String name, {
    CustomConnectorArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:connectors/v1:CustomConnector',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['customConnectorId', 'project'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    customConnectorId = registerOutput<String>('customConnectorId');
    customConnectorType = registerOutput<String>('customConnectorType');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    launchStage = registerOutput<String>('launchStage');
    logo = registerOutput<String>('logo');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [CustomConnector] resource.
  CustomConnector.reference(String urn)
    : super(
        'google-native:connectors/v1:CustomConnector',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    customConnectorId = registerOutput<String>('customConnectorId');
    customConnectorType = registerOutput<String>('customConnectorType');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    launchStage = registerOutput<String>('launchStage');
    logo = registerOutput<String>('logo');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    updateTime = registerOutput<String>('updateTime');
  }
}
