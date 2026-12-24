// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_service_attachment_compute_v1_args_doc}
/// Arguments for getServiceAttachment.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_service_attachment_compute_v1_args_doc}
class const GetServiceAttachmentComputeV1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'region': region,
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
