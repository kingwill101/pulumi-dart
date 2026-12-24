// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_product_access_approval_config.dart';
import 'data_product_access_group.dart';

/// {@template pulumi_dataplex_data_product_data_product_args_doc}
/// The set of arguments for DataProduct.
/// {@endtemplate}
/// {@macro pulumi_dataplex_data_product_data_product_args_doc}
class const DataProductArgs({
  /// Configuration for access approval for the data product.
  /// Structure is documented below.
  final pulumi.Input<DataProductAccessApprovalConfig?>? accessApprovalConfig,

  /// Custom user defined access groups at the data product level.
  /// Structure is documented below.
  final pulumi.Input<List<DataProductAccessGroup>?>? accessGroups,

  /// The ID of the data product.
  required final pulumi.Input<String> dataProductId,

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
  required final pulumi.Input<String> displayName,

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
  required final pulumi.Input<String> location,

  /// Emails of the owners.
  required final pulumi.Input<List<String>> ownerEmails,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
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
      'dataProductId': dataProductId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'icon': ?icon,
      'labels': ?labels,
      'location': location,
      'ownerEmails': ownerEmails,
      'project': ?project,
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
      dataProductId: pulumi.decodeInput(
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
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      ownerEmails: pulumi.decodeInput(
        map['ownerEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
