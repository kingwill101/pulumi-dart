// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual network model
class const VirtualNetworkResponse({
  /// can be used in vm creation/deletion
  required final pulumi.Input<bool> assignable,

  /// virtual network id (privateCloudId:vsphereId)
  required final pulumi.Input<String> id,

  /// Azure region
  required final pulumi.Input<String> location,

  /// {VirtualNetworkName}
  required final pulumi.Input<String> name,

  /// The Private Cloud id
  required final pulumi.Input<String> privateCloudId,

  /// {resourceProviderNamespace}/{resourceType}
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignable': assignable,
      'id': id,
      'location': location,
      'name': name,
      'privateCloudId': privateCloudId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignable: pulumi.decodeInput(map['assignable'], pulumi.decodeBool),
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
