// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_product_access_approval_config.dart';
import 'data_product_access_group.dart';

/// Input properties used for looking up and filtering DataProduct resources.
class const DataProductState({
  /// Configuration for access approval for the data product.
  /// Structure is documented below.
  final pulumi.Input<DataProductAccessApprovalConfig?>? accessApprovalConfig,

  /// Custom user defined access groups at the data product level.
  /// Structure is documented below.
  final pulumi.Input<List<DataProductAccessGroup>?>? accessGroups,

  /// Number of associated data assets.
  final pulumi.Input<int?>? assetCount,

  /// Creation timestamp.
  final pulumi.Input<String?>? createTime,

  /// The ID of the data product.
  final pulumi.Input<String?>? dataProductId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the data product.
  final pulumi.Input<String?>? description,

  /// User-friendly display name.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Checksum for concurrency control.
  final pulumi.Input<String?>? etag,

  /// Base64 encoded image representing the data product. Max Size: 3.0MiB
  /// Expected image dimensions are 512x512 pixels, however the API only
  /// performs validation on size of the encoded data.
  /// Note: For byte fields, the content of the fields are base64-encoded (which
  /// increases the size of the data by 33-36%) when using JSON on the wire.
  final pulumi.Input<String?>? icon,

  /// User-defined labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the data product.
  final pulumi.Input<String?>? location,

  /// The relative resource name of the data product.
  final pulumi.Input<String?>? name,

  /// Emails of the owners.
  final pulumi.Input<List<String>?>? ownerEmails,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// System generated unique ID.
  final pulumi.Input<String?>? uid,

  /// Last update timestamp.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessApprovalConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataProductAccessApprovalConfig,
            Map<String, dynamic>
          >(accessApprovalConfig, (value) => value.toMap()),
      'accessGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataProductAccessGroup>,
            List<Map<String, dynamic>>
          >(
            accessGroups,
            (value) =>
                pulumi.Input.encodeList<
                  DataProductAccessGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assetCount': ?assetCount,
      'createTime': ?createTime,
      'dataProductId': ?dataProductId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'icon': ?icon,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'ownerEmails': ?ownerEmails,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessApprovalConfig: pulumi.decodeOptionalObjectInput(
        map['accessApprovalConfig'],
        DataProductAccessApprovalConfig.fromMap,
      ),
      accessGroups: pulumi.decodeOptionalInput(
        map['accessGroups'],
        (value) =>
            pulumi.decodeObjectList(value, DataProductAccessGroup.fromMap),
      ),
      assetCount: pulumi.decodeOptionalInput(
        map['assetCount'],
        pulumi.decodeInt,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataProductId: pulumi.decodeOptionalInput(
        map['dataProductId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerEmails: pulumi.decodeOptionalInput(
        map['ownerEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
