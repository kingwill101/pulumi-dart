// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_awsconnector_get_s3_control_multi_region_access_point_policy_document_args_doc}
/// Arguments for getS3ControlMultiRegionAccessPointPolicyDocument.
/// {@endtemplate}
/// {@macro pulumi_awsconnector_get_s3_control_multi_region_access_point_policy_document_args_doc}
class const GetS3ControlMultiRegionAccessPointPolicyDocumentArgs({
  /// Name of S3ControlMultiRegionAccessPointPolicyDocument
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
