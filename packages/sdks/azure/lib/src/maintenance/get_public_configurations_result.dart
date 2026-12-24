// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_public_configurations_config.dart';

/// Result data returned by getPublicConfigurations.
class const GetPublicConfigurationsResult({
  /// A `configs` block as defined below.
  final List<GetPublicConfigurationsConfig>? configs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location of the Public Maintenance Configuration.
  final String? location,

  /// The rate at which a maintenance window is expected to recur.
  final String? recurEvery,
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs': ?switch (configs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPublicConfigurationsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'recurEvery': ?recurEvery,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeOptional(
        map['configs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPublicConfigurationsConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      recurEvery: pulumi.decodeOptional(map['recurEvery'], pulumi.decodeString),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
