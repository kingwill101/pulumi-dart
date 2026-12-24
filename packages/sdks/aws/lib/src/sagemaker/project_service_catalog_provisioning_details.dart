// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_service_catalog_provisioning_details_provisioning_parameter.dart';

class const ProjectServiceCatalogProvisioningDetails({
  /// The path identifier of the product. This value is optional if the product has a default path, and required if the product has more than one path.
  final pulumi.Input<String?>? pathId,

  /// The ID of the product to provision.
  required final pulumi.Input<String> productId,

  /// The ID of the provisioning artifact.
  final pulumi.Input<String?>? provisioningArtifactId,

  /// A list of key value pairs that you specify when you provision a product. See Provisioning Parameter below.
  final pulumi.Input<
    List<ProjectServiceCatalogProvisioningDetailsProvisioningParameter>?
  >?
  provisioningParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pathId': ?pathId,
      'productId': productId,
      'provisioningArtifactId': ?provisioningArtifactId,
      'provisioningParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectServiceCatalogProvisioningDetailsProvisioningParameter>,
            List<Map<String, dynamic>>
          >(
            provisioningParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectServiceCatalogProvisioningDetailsProvisioningParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pathId: pulumi.decodeOptionalInput(map['pathId'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      provisioningArtifactId: pulumi.decodeOptionalInput(
        map['provisioningArtifactId'],
        pulumi.decodeString,
      ),
      provisioningParameters: pulumi.decodeOptionalInput(
        map['provisioningParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectServiceCatalogProvisioningDetailsProvisioningParameter.fromMap,
        ),
      ),
    );
  }
}
