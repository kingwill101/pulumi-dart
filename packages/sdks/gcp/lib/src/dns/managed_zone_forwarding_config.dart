// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_forwarding_config_outbound_endpoint.dart';
import 'managed_zone_forwarding_config_target_name_server.dart';

class const ManagedZoneForwardingConfig({
  /// The list of outbound endpoints to use for queries.
  /// Structure is documented below.
  final pulumi.Input<List<ManagedZoneForwardingConfigOutboundEndpoint>?>?
  outboundEndpoints,

  /// List of target name servers to forward to. Cloud DNS will
  /// select the best available name server if more than
  /// one target is given.
  /// Structure is documented below.
  required final pulumi.Input<List<ManagedZoneForwardingConfigTargetNameServer>>
  targetNameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outboundEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedZoneForwardingConfigOutboundEndpoint>,
            List<Map<String, dynamic>>
          >(
            outboundEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZoneForwardingConfigOutboundEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetNameServers':
          pulumi.Input.mapInputValue<
            List<ManagedZoneForwardingConfigTargetNameServer>,
            List<Map<String, dynamic>>
          >(
            targetNameServers,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZoneForwardingConfigTargetNameServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outboundEndpoints: pulumi.decodeOptionalInput(
        map['outboundEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZoneForwardingConfigOutboundEndpoint.fromMap,
        ),
      ),
      targetNameServers: pulumi.decodeInput(
        map['targetNameServers'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZoneForwardingConfigTargetNameServer.fromMap,
        ),
      ),
    );
  }
}
