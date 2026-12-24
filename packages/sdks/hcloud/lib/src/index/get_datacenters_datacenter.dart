// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatacentersDatacenter({
  /// List of currently available Server Types in the Datacenter.
  required final pulumi.Input<List<int>> availableServerTypeIds,

  /// Description of the Datacenter.
  required final pulumi.Input<String> description,

  /// ID of the Datacenter.
  required final pulumi.Input<int> id,

  /// Location of the Datacenter. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  required final pulumi.Input<Map<String, String>> location,

  /// Name of the Datacenter.
  required final pulumi.Input<String> name,

  /// List of supported Server Types in the Datacenter.
  required final pulumi.Input<List<int>> supportedServerTypeIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableServerTypeIds': availableServerTypeIds,
      'description': description,
      'id': id,
      'location': location,
      'name': name,
      'supportedServerTypeIds': supportedServerTypeIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableServerTypeIds: pulumi.decodeInput(
        map['availableServerTypeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      location: pulumi.decodeInput(
        map['location'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      supportedServerTypeIds: pulumi.decodeInput(
        map['supportedServerTypeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
