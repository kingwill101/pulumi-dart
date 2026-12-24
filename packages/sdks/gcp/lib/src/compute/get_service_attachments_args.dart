// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_service_attachments_get_service_attachments_args_doc}
/// Arguments for getServiceAttachments.
/// {@endtemplate}
/// {@macro pulumi_compute_get_service_attachments_get_service_attachments_args_doc}
class const GetServiceAttachmentsArgs({
  /// A filter expression that filters service attachments listed in the
  /// response. See the
  /// [API `filter` parameter documentation](https://cloud.google.com/compute/docs/reference/rest/v1/serviceAttachments/list#query-parameters)
  /// for details.
  final pulumi.Input<String?>? filter,

  /// The project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region in which the resource belongs.
  /// If it is not provided, the provider region is used.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
