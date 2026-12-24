// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatacenter.
class const GetDatacenterResult({
  /// List of currently available Server Types in the Datacenter.
  final List<int>? availableServerTypeIds,

  /// Description of the Datacenter.
  final String? description,

  /// ID of the Datacenter.
  final int? id,

  /// Location of the Datacenter. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  final Map<String, String>? location,

  /// Name of the Datacenter.
  final String? name,

  /// List of supported Server Types in the Datacenter.
  final List<int>? supportedServerTypeIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableServerTypeIds': ?availableServerTypeIds,
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'supportedServerTypeIds': ?supportedServerTypeIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableServerTypeIds: pulumi.decodeOptional(
        map['availableServerTypeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      location: pulumi.decodeOptional(
        map['location'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      supportedServerTypeIds: pulumi.decodeOptional(
        map['supportedServerTypeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
