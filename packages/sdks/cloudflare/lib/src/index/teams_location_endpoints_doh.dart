// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_location_endpoints_doh_network.dart';

class const TeamsLocationEndpointsDoh({
  /// Indicate whether the DOH endpoint is enabled for this location.
  final pulumi.Input<bool?>? enabled,

  /// Specify the list of allowed source IP network ranges for this endpoint. When the list is empty, the endpoint allows all source IPs. The list takes effect only if the endpoint is enabled for this location.
  final pulumi.Input<List<TeamsLocationEndpointsDohNetwork>?>? networks,

  /// Specify whether the DOH endpoint requires user identity authentication.
  final pulumi.Input<bool?>? requireToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<TeamsLocationEndpointsDohNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  TeamsLocationEndpointsDohNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requireToken': ?requireToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          TeamsLocationEndpointsDohNetwork.fromMap,
        ),
      ),
      requireToken: pulumi.decodeOptionalInput(
        map['requireToken'],
        pulumi.decodeBool,
      ),
    );
  }
}
