// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProvisioningArtifactsProvisioningArtifactDetail({
  /// Indicates whether the product version is active.
  required final pulumi.Input<bool> active,

  /// The UTC time stamp of the creation time.
  required final pulumi.Input<String> createdTime,

  /// The description of the provisioning artifact.
  required final pulumi.Input<String> description,

  /// Information set by the administrator to provide guidance to end users about which provisioning artifacts to use.
  required final pulumi.Input<String> guidance,

  /// The identifier of the provisioning artifact.
  required final pulumi.Input<String> id,

  /// The name of the provisioning artifact.
  required final pulumi.Input<String> name,

  /// The type of provisioning artifact.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'createdTime': createdTime,
      'description': description,
      'guidance': guidance,
      'id': id,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      guidance: pulumi.decodeInput(map['guidance'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
