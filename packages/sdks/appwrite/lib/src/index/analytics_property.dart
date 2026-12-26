import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_property_args.dart';
import 'analytics_property_state.dart';

class AnalyticsProperty extends pulumi.CustomResource {
  /// The origins allowed to send events. Defaults to `["*"]`, which allows all.
  late final pulumi.Output<List<String>> allowedOrigins;

  /// The property ID, which clients name when they send an event. Changing this forces a new resource to be created.
  late final pulumi.Output<String> analyticsPropertyId;

  /// The property creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The primary domain to track, such as `example.com`. Mobile and agent properties can leave it empty. Defaults to empty.
  late final pulumi.Output<String> domain;

  /// Whether the property accepts events. Events sent to a disabled property are rejected as not found. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// Whether events sent from a client session record the signed-in user's ID, so traffic can be counted by user. Defaults to false.
  late final pulumi.Output<bool> identifyUsers;

  /// The property name.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The kind of product the property tracks: `web`, `mobile` or `agent`. It only changes which panels the console shows; every type accepts the same events. Defaults to `web`.
  late final pulumi.Output<String> type;

  /// The property last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [AnalyticsProperty].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AnalyticsProperty]. {@macro pulumi_index_analytics_property_analytics_property_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AnalyticsProperty(
    String name, {
    AnalyticsPropertyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/analyticsProperty:AnalyticsProperty',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    allowedOrigins = registerOutput<List<String>>(
      'allowedOrigins',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    analyticsPropertyId = registerOutput<String>('analyticsPropertyId');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    enabled = registerOutput<bool>('enabled');
    identifyUsers = registerOutput<bool>('identifyUsers');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [AnalyticsProperty] resource's state with the given [name] and [id].
  static AnalyticsProperty get(
    String name,
    pulumi.Input<String> id, {
    AnalyticsPropertyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AnalyticsProperty._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AnalyticsProperty._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/analyticsProperty:AnalyticsProperty',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    allowedOrigins = registerOutput<List<String>>(
      'allowedOrigins',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    analyticsPropertyId = registerOutput<String>('analyticsPropertyId');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    enabled = registerOutput<bool>('enabled');
    identifyUsers = registerOutput<bool>('identifyUsers');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [AnalyticsProperty] resource.
  AnalyticsProperty.reference(String urn)
    : super(
        'appwrite:index/analyticsProperty:AnalyticsProperty',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    allowedOrigins = registerOutput<List<String>>(
      'allowedOrigins',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    analyticsPropertyId = registerOutput<String>('analyticsPropertyId');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    enabled = registerOutput<bool>('enabled');
    identifyUsers = registerOutput<bool>('identifyUsers');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
