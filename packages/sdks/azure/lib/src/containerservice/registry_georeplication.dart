// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryGeoreplication({
  /// A location where the container registry should be geo-replicated.
  required final pulumi.Input<String> location,

  /// Whether regional endpoint is enabled for this Container Registry?
  final pulumi.Input<bool?>? regionalEndpointEnabled,

  /// A mapping of tags to assign to this replication location.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether zone redundancy is enabled for this replication location? Defaults to `false`.
  ///
  /// &gt; **Note:** Changing the `zoneRedundancyEnabled` forces an underlying replication to be created.
  final pulumi.Input<bool?>? zoneRedundancyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'regionalEndpointEnabled': ?regionalEndpointEnabled,
      'tags': ?tags,
      'zoneRedundancyEnabled': ?zoneRedundancyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      regionalEndpointEnabled: pulumi.decodeOptionalInput(
        map['regionalEndpointEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundancyEnabled: pulumi.decodeOptionalInput(
        map['zoneRedundancyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
