import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_annotation_args.dart';
import 'analytics_annotation_state.dart';

class AnalyticsAnnotation extends pulumi.CustomResource {
  /// The annotation ID. Generated when not set. Changing this forces a new resource to be created.
  late final pulumi.Output<String> analyticsAnnotationId;

  /// The annotation text, up to 512 characters. It must not be blank; surrounding whitespace is kept as written.
  late final pulumi.Output<String> content;

  /// The annotation creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The point in time the annotation marks, as an RFC 3339 timestamp such as `2026-11-01T10:00:00Z`. It may be in the past or the future.
  late final pulumi.Output<String> date;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The ID of the analytics property the annotation belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> propertyId;

  /// The annotation last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The ID of the console user who created the annotation. Empty for one created with an API key, as this resource creates them.
  late final pulumi.Output<String> userId;

  /// Creates a new [AnalyticsAnnotation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AnalyticsAnnotation]. {@macro pulumi_index_analytics_annotation_analytics_annotation_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AnalyticsAnnotation(
    String name, {
    AnalyticsAnnotationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/analyticsAnnotation:AnalyticsAnnotation',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    analyticsAnnotationId = registerOutput<String>('analyticsAnnotationId');
    content = registerOutput<String>('content');
    createdAt = registerOutput<String>('createdAt');
    date = registerOutput<String>('date');
    projectId = registerOutput<String>('projectId');
    propertyId = registerOutput<String>('propertyId');
    updatedAt = registerOutput<String>('updatedAt');
    userId = registerOutput<String>('userId');
  }

  /// Gets an existing [AnalyticsAnnotation] resource's state with the given [name] and [id].
  static AnalyticsAnnotation get(
    String name,
    pulumi.Input<String> id, {
    AnalyticsAnnotationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AnalyticsAnnotation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AnalyticsAnnotation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/analyticsAnnotation:AnalyticsAnnotation',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    analyticsAnnotationId = registerOutput<String>('analyticsAnnotationId');
    content = registerOutput<String>('content');
    createdAt = registerOutput<String>('createdAt');
    date = registerOutput<String>('date');
    projectId = registerOutput<String>('projectId');
    propertyId = registerOutput<String>('propertyId');
    updatedAt = registerOutput<String>('updatedAt');
    userId = registerOutput<String>('userId');
  }

  /// Creates a typed reference to an existing [AnalyticsAnnotation] resource.
  AnalyticsAnnotation.reference(String urn)
    : super(
        'appwrite:index/analyticsAnnotation:AnalyticsAnnotation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    analyticsAnnotationId = registerOutput<String>('analyticsAnnotationId');
    content = registerOutput<String>('content');
    createdAt = registerOutput<String>('createdAt');
    date = registerOutput<String>('date');
    projectId = registerOutput<String>('projectId');
    propertyId = registerOutput<String>('propertyId');
    updatedAt = registerOutput<String>('updatedAt');
    userId = registerOutput<String>('userId');
  }
}
