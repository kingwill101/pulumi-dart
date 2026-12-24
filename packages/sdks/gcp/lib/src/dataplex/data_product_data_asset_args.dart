// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_product_data_asset_access_group_config.dart';

/// {@template pulumi_dataplex_data_product_data_asset_data_product_data_asset_args_doc}
/// The set of arguments for DataProductDataAsset.
/// {@endtemplate}
/// {@macro pulumi_dataplex_data_product_data_asset_data_product_data_asset_args_doc}
class const DataProductDataAssetArgs({
  /// Access groups configurations.
  /// Structure is documented below.
  final pulumi.Input<List<DataProductDataAssetAccessGroupConfig>?>?
  accessGroupConfigs,

  /// The ID of the data asset.
  required final pulumi.Input<String> dataAssetId,

  /// The ID of the parent data product.
  required final pulumi.Input<String> dataProductId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-defined labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the data asset.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Full resource name of the cloud resource.
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGroupConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataProductDataAssetAccessGroupConfig>,
            List<Map<String, dynamic>>
          >(
            accessGroupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  DataProductDataAssetAccessGroupConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataAssetId': dataAssetId,
      'dataProductId': dataProductId,
      'deletionPolicy': ?deletionPolicy,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'resource': resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGroupConfigs: pulumi.decodeOptionalInput(
        map['accessGroupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          DataProductDataAssetAccessGroupConfig.fromMap,
        ),
      ),
      dataAssetId: pulumi.decodeInput(map['dataAssetId'], pulumi.decodeString),
      dataProductId: pulumi.decodeInput(
        map['dataProductId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
