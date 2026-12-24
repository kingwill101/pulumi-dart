// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_byoip_prefix_resources_address.dart';

/// Result data returned by getByoipPrefixResources.
class const GetByoipPrefixResourcesResult({
  /// A list of IP addresses allocated from the BYOIP prefix. Each address has the following attributes:
  final List<GetByoipPrefixResourcesAddress>? addresses,
  final String? byoipPrefixUuid,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?switch (addresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetByoipPrefixResourcesAddress,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'byoipPrefixUuid': ?byoipPrefixUuid,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptional(
        map['addresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetByoipPrefixResourcesAddress.fromMap,
        ),
      ),
      byoipPrefixUuid: pulumi.decodeOptional(
        map['byoipPrefixUuid'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
