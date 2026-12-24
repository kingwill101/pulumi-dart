// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_connectivity_configurationlist_active_connectivity_configurations_response.dart';

/// Result data returned by listActiveConnectivityConfigurations.
class const ListActiveConnectivityConfigurationsResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of active connectivity configurations.
  final List<
    ActiveConnectivityConfigurationlistActiveConnectivityConfigurationsResponse
  >?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skipToken': ?skipToken,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ActiveConnectivityConfigurationlistActiveConnectivityConfigurationsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skipToken: pulumi.decodeOptional(map['skipToken'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ActiveConnectivityConfigurationlistActiveConnectivityConfigurationsResponse
              .fromMap,
        ),
      ),
    );
  }
}
