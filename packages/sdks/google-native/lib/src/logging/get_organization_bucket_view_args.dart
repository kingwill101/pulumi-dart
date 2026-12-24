// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_organization_bucket_view_args_doc}
/// Arguments for getOrganizationBucketView.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_organization_bucket_view_args_doc}
class const GetOrganizationBucketViewArgs({
  required final pulumi.Input<String> bucketId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> viewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': bucketId,
      'location': location,
      'organizationId': organizationId,
      'viewId': viewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      viewId: pulumi.decodeInput(map['viewId'], pulumi.decodeString),
    );
  }
}
