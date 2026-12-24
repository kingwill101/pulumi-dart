// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumesVolume({
  required final pulumi.Input<bool> deleteProtection,
  required final pulumi.Input<int> id,
  required final pulumi.Input<Map<String, String>> labels,
  required final pulumi.Input<String> linuxDevice,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> name,
  final pulumi.Input<int?>? serverId,
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': deleteProtection,
      'id': id,
      'labels': labels,
      'linuxDevice': linuxDevice,
      'location': ?location,
      'name': name,
      'serverId': ?serverId,
      'size': size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linuxDevice: pulumi.decodeInput(map['linuxDevice'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
    );
  }
}
