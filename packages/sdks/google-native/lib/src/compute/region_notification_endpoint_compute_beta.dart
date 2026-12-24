import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_endpoint_grpc_settings_response_compute_beta.dart';
import 'region_notification_endpoint_compute_beta_args.dart';

/// Create a NotificationEndpoint in the specified project in the given region using the parameters that are included in the request.
class RegionNotificationEndpointComputeBeta extends pulumi.CustomResource {
  /// Creation timestamp in RFC3339 text format.
  late final pulumi.Output<String> creationTimestamp;

  /// An optional description of this resource. Provide this property when you create the resource.
  late final pulumi.Output<String> description;

  /// Settings of the gRPC notification endpoint including the endpoint URL and the retry duration.
  late final pulumi.Output<NotificationEndpointGrpcSettingsResponseComputeBeta>
  grpcSettings;

  /// Type of the resource. Always compute#notificationEndpoint for notification endpoints.
  late final pulumi.Output<String> kind;

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> region;

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  late final pulumi.Output<String?> requestId;

  /// Server-defined URL for the resource.
  late final pulumi.Output<String> selfLink;

  /// Creates a new [RegionNotificationEndpointComputeBeta].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RegionNotificationEndpointComputeBeta]. {@macro pulumi_compute_beta_region_notification_endpoint_compute_beta_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RegionNotificationEndpointComputeBeta(
    String name, {
    RegionNotificationEndpointComputeBetaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:compute/beta:RegionNotificationEndpoint',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['project', 'region'],
         ).merge(options),
       ) {
    creationTimestamp = registerOutput<String>('creationTimestamp');
    description = registerOutput<String>('description');
    grpcSettings =
        registerOutput<NotificationEndpointGrpcSettingsResponseComputeBeta>(
          'grpcSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            NotificationEndpointGrpcSettingsResponseComputeBeta.fromMap,
          ),
        );
    kind = registerOutput<String>('kind');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    region = registerOutput<String>('region');
    requestId = registerOutput<String?>('requestId');
    selfLink = registerOutput<String>('selfLink');
  }

  /// Creates a typed reference to an existing [RegionNotificationEndpointComputeBeta] resource.
  RegionNotificationEndpointComputeBeta.reference(String urn)
    : super(
        'google-native:compute/beta:RegionNotificationEndpoint',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    creationTimestamp = registerOutput<String>('creationTimestamp');
    description = registerOutput<String>('description');
    grpcSettings =
        registerOutput<NotificationEndpointGrpcSettingsResponseComputeBeta>(
          'grpcSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            NotificationEndpointGrpcSettingsResponseComputeBeta.fromMap,
          ),
        );
    kind = registerOutput<String>('kind');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    region = registerOutput<String>('region');
    requestId = registerOutput<String?>('requestId');
    selfLink = registerOutput<String>('selfLink');
  }
}
