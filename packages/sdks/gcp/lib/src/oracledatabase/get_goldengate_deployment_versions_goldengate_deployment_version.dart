// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_goldengate_deployment_versions_goldengate_deployment_version_property.dart';

class const GetGoldengateDeploymentVersionsGoldengateDeploymentVersion({
  /// The name of the Goldengate Deployment Version resource.
  required final pulumi.Input<String> name,

  /// The Oracle Cloud Infrastructure OCID of the Goldengate Deployment Version resource.
  required final pulumi.Input<String> ocid,

  /// The properties of the Goldengate Deployment Version resource.
  required final pulumi.Input<
    List<GetGoldengateDeploymentVersionsGoldengateDeploymentVersionProperty>
  >
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'ocid': ocid,
      'properties':
          pulumi.Input.mapInputValue<
            List<
              GetGoldengateDeploymentVersionsGoldengateDeploymentVersionProperty
            >,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetGoldengateDeploymentVersionsGoldengateDeploymentVersionProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGoldengateDeploymentVersionsGoldengateDeploymentVersionProperty
              .fromMap,
        ),
      ),
    );
  }
}
