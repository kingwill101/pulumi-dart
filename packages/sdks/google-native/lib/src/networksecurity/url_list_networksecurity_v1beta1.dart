import 'package:pulumi/pulumi.dart' as pulumi;

import 'url_list_networksecurity_v1beta1_args.dart';

/// Creates a new UrlList in a given project and location.
class UrlListNetworksecurityV1beta1 extends pulumi.CustomResource {
  /// Time when the security policy was created.
  late final pulumi.Output<String> createTime;

  /// Optional. Free-text description of the resource.
  late final pulumi.Output<String> description;
  late final pulumi.Output<String> location;

  /// Name of the resource provided by the user. Name is of the form projects/{project}/locations/{location}/urlLists/{url_list} url_list should match the pattern:(^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$).
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Time when the security policy was updated.
  late final pulumi.Output<String> updateTime;

  /// Required. Short name of the UrlList resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "url_list".
  late final pulumi.Output<String> urlListId;

  /// FQDNs and URLs.
  late final pulumi.Output<List<String>> values;

  /// Creates a new [UrlListNetworksecurityV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [UrlListNetworksecurityV1beta1]. {@macro pulumi_networksecurity_v1beta1_url_list_networksecurity_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  UrlListNetworksecurityV1beta1(
    String name, {
    UrlListNetworksecurityV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:networksecurity/v1beta1:UrlList',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project', 'urlListId'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    updateTime = registerOutput<String>('updateTime');
    urlListId = registerOutput<String>('urlListId');
    values = registerOutput<List<String>>(
      'values',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [UrlListNetworksecurityV1beta1] resource.
  UrlListNetworksecurityV1beta1.reference(String urn)
    : super(
        'google-native:networksecurity/v1beta1:UrlList',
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
    updateTime = registerOutput<String>('updateTime');
    urlListId = registerOutput<String>('urlListId');
    values = registerOutput<List<String>>(
      'values',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
