import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_bucket_view_args.dart';

/// Creates a view over log entries in a log bucket. A bucket may contain a maximum of 30 views.
/// Auto-naming is currently not supported for this resource.
class OrganizationBucketView extends pulumi.CustomResource {
  late final pulumi.Output<String> bucketId;

  /// The creation timestamp of the view.
  late final pulumi.Output<String> createTime;

  /// Describes this view.
  late final pulumi.Output<String> description;

  /// Filter that restricts which log entries in a bucket are visible in this view.Filters are restricted to be a logical AND of ==/!= of any of the following: originating project/folder/organization/billing account. resource type log idFor example:SOURCE("projects/myproject") AND resource.type = "gce_instance" AND LOG_ID("stdout")
  late final pulumi.Output<String> filter;
  late final pulumi.Output<String> location;

  /// The resource name of the view.For example:projects/my-project/locations/global/buckets/my-bucket/views/my-view
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> organizationId;

  /// The last update timestamp of the view.
  late final pulumi.Output<String> updateTime;

  /// Required. A client-assigned identifier such as "my-view". Identifiers are limited to 100 characters and can include only letters, digits, underscores, hyphens, and periods.
  late final pulumi.Output<String> viewId;

  /// Creates a new [OrganizationBucketView].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationBucketView]. {@macro pulumi_logging_v2_organization_bucket_view_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationBucketView(
    String name, {
    OrganizationBucketViewArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:logging/v2:OrganizationBucketView',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'bucketId',
             'location',
             'organizationId',
             'viewId',
           ],
         ).merge(options),
       ) {
    bucketId = registerOutput<String>('bucketId');
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    filter = registerOutput<String>('filter');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    updateTime = registerOutput<String>('updateTime');
    viewId = registerOutput<String>('viewId');
  }

  /// Creates a typed reference to an existing [OrganizationBucketView] resource.
  OrganizationBucketView.reference(String urn)
    : super(
        'google-native:logging/v2:OrganizationBucketView',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    bucketId = registerOutput<String>('bucketId');
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    filter = registerOutput<String>('filter');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    updateTime = registerOutput<String>('updateTime');
    viewId = registerOutput<String>('viewId');
  }
}
