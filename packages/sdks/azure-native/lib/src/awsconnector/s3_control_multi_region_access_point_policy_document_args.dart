// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_control_multi_region_access_point_policy_document_properties.dart';

/// {@template pulumi_awsconnector_s3_control_multi_region_access_point_policy_document_args_doc}
/// The set of arguments for S3ControlMultiRegionAccessPointPolicyDocument.
/// {@endtemplate}
/// {@macro pulumi_awsconnector_s3_control_multi_region_access_point_policy_document_args_doc}
class const S3ControlMultiRegionAccessPointPolicyDocumentArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of S3ControlMultiRegionAccessPointPolicyDocument
  final pulumi.Input<String?>? name,

  /// The resource-specific properties for this resource.
  final pulumi.Input<S3ControlMultiRegionAccessPointPolicyDocumentProperties?>?
  properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            S3ControlMultiRegionAccessPointPolicyDocumentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        S3ControlMultiRegionAccessPointPolicyDocumentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
