// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTemplateServiceMesh({
  /// The Mesh resource name. For more information see https://cloud.google.com/service-mesh/docs/reference/network-services/rest/v1/projects.locations.meshes#resource:-mesh.
  final pulumi.Input<String?>? mesh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mesh': ?mesh};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mesh: pulumi.decodeOptionalInput(map['mesh'], pulumi.decodeString),
    );
  }
}
