// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_alternative_name_server_config_outbound_endpoint.dart';
import 'policy_alternative_name_server_config_target_name_server.dart';

class const PolicyAlternativeNameServerConfig({
  /// The list of outbound endpoints to use for queries.
  /// Structure is documented below.
  final pulumi.Input<List<PolicyAlternativeNameServerConfigOutboundEndpoint>?>?
  outboundEndpoints,

  /// Sets an alternative name server for the associated networks. When specified,
  /// all DNS queries are forwarded to a name server that you choose. Names such as .internal
  /// are not available when an alternative name server is specified.
  /// Structure is documented below.
  required final pulumi.Input<
    List<PolicyAlternativeNameServerConfigTargetNameServer>
  >
  targetNameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outboundEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyAlternativeNameServerConfigOutboundEndpoint>,
            List<Map<String, dynamic>>
          >(
            outboundEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyAlternativeNameServerConfigOutboundEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetNameServers':
          pulumi.Input.mapInputValue<
            List<PolicyAlternativeNameServerConfigTargetNameServer>,
            List<Map<String, dynamic>>
          >(
            targetNameServers,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyAlternativeNameServerConfigTargetNameServer,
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
          PolicyAlternativeNameServerConfigOutboundEndpoint.fromMap,
        ),
      ),
      targetNameServers: pulumi.decodeInput(
        map['targetNameServers'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyAlternativeNameServerConfigTargetNameServer.fromMap,
        ),
      ),
    );
  }
}
