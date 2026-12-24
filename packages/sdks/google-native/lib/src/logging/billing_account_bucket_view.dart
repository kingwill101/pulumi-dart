import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_account_bucket_view_args.dart';

/// Creates a view over log entries in a log bucket. A bucket may contain a maximum of 30 views.
/// Auto-naming is currently not supported for this resource.
class BillingAccountBucketView extends pulumi.CustomResource {
  late final pulumi.Output<String> billingAccountId;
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

  /// The last update timestamp of the view.
  late final pulumi.Output<String> updateTime;

  /// Required. A client-assigned identifier such as "my-view". Identifiers are limited to 100 characters and can include only letters, digits, underscores, hyphens, and periods.
  late final pulumi.Output<String> viewId;

  /// Creates a new [BillingAccountBucketView].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [BillingAccountBucketView]. {@macro pulumi_logging_v2_billing_account_bucket_view_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  BillingAccountBucketView(
    String name, {
    BillingAccountBucketViewArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:logging/v2:BillingAccountBucketView',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'billingAccountId',
             'bucketId',
             'location',
             'viewId',
           ],
         ).merge(options),
       ) {
    billingAccountId = registerOutput<String>('billingAccountId');
    bucketId = registerOutput<String>('bucketId');
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    filter = registerOutput<String>('filter');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    updateTime = registerOutput<String>('updateTime');
    viewId = registerOutput<String>('viewId');
  }

  /// Creates a typed reference to an existing [BillingAccountBucketView] resource.
  BillingAccountBucketView.reference(String urn)
    : super(
        'google-native:logging/v2:BillingAccountBucketView',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    billingAccountId = registerOutput<String>('billingAccountId');
    bucketId = registerOutput<String>('bucketId');
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    filter = registerOutput<String>('filter');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    updateTime = registerOutput<String>('updateTime');
    viewId = registerOutput<String>('viewId');
  }
}
