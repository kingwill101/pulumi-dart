// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_product_data_asset_access_group_config.dart';

/// Input properties used for looking up and filtering DataProductDataAsset resources.
class const DataProductDataAssetState({
  /// Access groups configurations.
  /// Structure is documented below.
  final pulumi.Input<List<DataProductDataAssetAccessGroupConfig>?>?
  accessGroupConfigs,

  /// The ID of the data asset.
  final pulumi.Input<String?>? dataAssetId,

  /// The ID of the parent data product.
  final pulumi.Input<String?>? dataProductId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// User-defined labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the data asset.
  final pulumi.Input<String?>? location,

  /// The relative resource name of the data asset.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Full resource name of the cloud resource.
  final pulumi.Input<String?>? resource,

  /// System generated unique ID.
  final pulumi.Input<String?>? uid,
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
      'dataAssetId': ?dataAssetId,
      'dataProductId': ?dataProductId,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'resource': ?resource,
      'uid': ?uid,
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
      dataAssetId: pulumi.decodeOptionalInput(
        map['dataAssetId'],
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
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
