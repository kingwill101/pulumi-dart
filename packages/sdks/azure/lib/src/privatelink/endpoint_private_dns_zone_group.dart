// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointPrivateDnsZoneGroup({
  /// The ID of the Private DNS Zone Config.
  final pulumi.Input<String?>? id,

  /// Specifies the Name of the Private DNS Zone Group.
  required final pulumi.Input<String> name,

  /// Specifies the list of Private DNS Zones to include within the `privateDnsZoneGroup`.
  required final pulumi.Input<List<String>> privateDnsZoneIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': name,
      'privateDnsZoneIds': privateDnsZoneIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateDnsZoneIds: pulumi.decodeInput(
        map['privateDnsZoneIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
