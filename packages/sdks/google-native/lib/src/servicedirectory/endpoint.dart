import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_args.dart';

/// Creates an endpoint, and returns the new endpoint.
class Endpoint extends pulumi.CustomResource {
  /// Optional. An IPv4 or IPv6 address. Service Directory rejects bad addresses like: * `8.8.8` * `8.8.8.8:53` * `test:bad:address` * `[::1]` * `[::1]:8080` Limited to 45 characters.
  late final pulumi.Output<String> address;

  /// Optional. Annotations for the endpoint. This data can be consumed by service clients. Restrictions: * The entire annotations dictionary may contain up to 512 characters, spread accoss all key-value pairs. Annotations that go beyond this limit are rejected * Valid annotation keys have two segments: an optional prefix and name, separated by a slash (/). The name segment is required and must be 63 characters or less, beginning and ending with an alphanumeric character ([a-z0-9A-Z]) with dashes (-), underscores (_), dots (.), and alphanumerics between. The prefix is optional. If specified, the prefix must be a DNS subdomain: a series of DNS labels separated by dots (.), not longer than 253 characters in total, followed by a slash (/) Annotations that fails to meet these requirements are rejected. Note: This field is equivalent to the `metadata` field in the v1beta1 API. They have the same syntax and read/write to the same location in Service Directory.
  late final pulumi.Output<Map<String, String>> annotations;

  /// Required. The Resource ID must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z](?:[-a-z0-9]{0,61}[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  late final pulumi.Output<String> endpointId;
  late final pulumi.Output<String> location;

  /// Immutable. The resource name for the endpoint in the format `projects/*/locations/*/namespaces/*/services/*/endpoints/*`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> namespaceId;

  /// Immutable. The Google Compute Engine network (VPC) of the endpoint in the format `projects//locations/global/networks/*`. The project must be specified by project number (project id is rejected). Incorrectly formatted networks are rejected, we also check to make sure that you have the servicedirectory.networks.attach permission on the project specified.
  late final pulumi.Output<String> network;

  /// Optional. Service Directory rejects values outside of `[0, 65535]`.
  late final pulumi.Output<int> port;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> serviceId;

  /// The globally unique identifier of the endpoint in the UUID4 format.
  late final pulumi.Output<String> uid;

  /// Creates a new [Endpoint].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Endpoint]. {@macro pulumi_servicedirectory_v1_endpoint_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Endpoint(
    String name, {
    EndpointArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:servicedirectory/v1:Endpoint',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'endpointId',
             'location',
             'namespaceId',
             'project',
             'serviceId',
           ],
         ).merge(options),
       ) {
    address = registerOutput<String>('address');
    annotations = registerOutput<Map<String, String>>(
      'annotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    endpointId = registerOutput<String>('endpointId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    namespaceId = registerOutput<String>('namespaceId');
    network = registerOutput<String>('network');
    port = registerOutput<int>('port');
    project = registerOutput<String>('project');
    serviceId = registerOutput<String>('serviceId');
    uid = registerOutput<String>('uid');
  }

  /// Creates a typed reference to an existing [Endpoint] resource.
  Endpoint.reference(String urn)
    : super(
        'google-native:servicedirectory/v1:Endpoint',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    address = registerOutput<String>('address');
    annotations = registerOutput<Map<String, String>>(
      'annotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    endpointId = registerOutput<String>('endpointId');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    namespaceId = registerOutput<String>('namespaceId');
    network = registerOutput<String>('network');
    port = registerOutput<int>('port');
    project = registerOutput<String>('project');
    serviceId = registerOutput<String>('serviceId');
    uid = registerOutput<String>('uid');
  }
}
