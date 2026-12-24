import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_servicedirectory_v1beta1_args.dart';

/// Creates a namespace, and returns the new namespace.
class NamespaceServicedirectoryV1beta1 extends pulumi.CustomResource {
  /// The timestamp when the namespace was created.
  late final pulumi.Output<String> createTime;

  /// Optional. Resource labels associated with this namespace. No more than 64 user labels can be associated with a given resource. Label keys and values can be no longer than 63 characters.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Immutable. The resource name for the namespace in the format `projects/*/locations/*/namespaces/*`.
  late final pulumi.Output<String> name;

  /// Required. The Resource ID must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z](?:[-a-z0-9]{0,61}[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  late final pulumi.Output<String> namespaceId;
  late final pulumi.Output<String> project;

  /// A globally unique identifier (in UUID4 format) for this namespace.
  late final pulumi.Output<String> uid;

  /// The timestamp when the namespace was last updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [NamespaceServicedirectoryV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [NamespaceServicedirectoryV1beta1]. {@macro pulumi_servicedirectory_v1beta1_namespace_servicedirectory_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  NamespaceServicedirectoryV1beta1(
    String name, {
    NamespaceServicedirectoryV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:servicedirectory/v1beta1:Namespace',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'namespaceId', 'project'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    namespaceId = registerOutput<String>('namespaceId');
    project = registerOutput<String>('project');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [NamespaceServicedirectoryV1beta1] resource.
  NamespaceServicedirectoryV1beta1.reference(String urn)
    : super(
        'google-native:servicedirectory/v1beta1:Namespace',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    namespaceId = registerOutput<String>('namespaceId');
    project = registerOutput<String>('project');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }
}
