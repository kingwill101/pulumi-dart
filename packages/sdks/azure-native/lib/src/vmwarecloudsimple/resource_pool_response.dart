// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource pool model
class const ResourcePoolResponse({
  /// Hierarchical resource pool name
  required final pulumi.Input<String> fullName,

  /// resource pool id (privateCloudId:vsphereId)
  required final pulumi.Input<String> id,

  /// Azure region
  required final pulumi.Input<String> location,

  /// {ResourcePoolName}
  required final pulumi.Input<String> name,

  /// The Private Cloud Id
  required final pulumi.Input<String> privateCloudId,

  /// {resourceProviderNamespace}/{resourceType}
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullName': fullName,
      'id': id,
      'location': location,
      'name': name,
      'privateCloudId': privateCloudId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullName: pulumi.decodeInput(map['fullName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
