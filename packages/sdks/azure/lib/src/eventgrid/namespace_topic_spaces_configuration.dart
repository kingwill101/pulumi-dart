// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_topic_spaces_configuration_dynamic_routing_enrichment.dart';
import 'namespace_topic_spaces_configuration_static_routing_enrichment.dart';

class const NamespaceTopicSpacesConfiguration({
  /// Specifies a list of alternative sources for the client authentication name from the client certificate. Possible values are `ClientCertificateDns`, `ClientCertificateEmail`, `ClientCertificateIp`, `ClientCertificateSubject` and `ClientCertificateUri`.
  final pulumi.Input<List<String>?>? alternativeAuthenticationNameSources,

  /// One or more `dynamicRoutingEnrichment` blocks as defined below.
  final pulumi.Input<
    List<NamespaceTopicSpacesConfigurationDynamicRoutingEnrichment>?
  >?
  dynamicRoutingEnrichments,

  /// Specifies the maximum number of client sessions per authentication name. Valid values can be between `1` and `100`.
  final pulumi.Input<int?>? maximumClientSessionsPerAuthenticationName,

  /// Specifies the maximum session expiry interval allowed for all MQTT clients connecting to the Event Grid namespace. Valid values can be between `1` and `8`.
  final pulumi.Input<int?>? maximumSessionExpiryInHours,

  /// Specifies the Event Grid topic resource ID to route messages to.
  final pulumi.Input<String?>? routeTopicId,

  /// One or more `staticRoutingEnrichment` blocks as defined below.
  final pulumi.Input<
    List<NamespaceTopicSpacesConfigurationStaticRoutingEnrichment>?
  >?
  staticRoutingEnrichments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeAuthenticationNameSources':
          ?alternativeAuthenticationNameSources,
      'dynamicRoutingEnrichments':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceTopicSpacesConfigurationDynamicRoutingEnrichment>,
            List<Map<String, dynamic>>
          >(
            dynamicRoutingEnrichments,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceTopicSpacesConfigurationDynamicRoutingEnrichment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maximumClientSessionsPerAuthenticationName':
          ?maximumClientSessionsPerAuthenticationName,
      'maximumSessionExpiryInHours': ?maximumSessionExpiryInHours,
      'routeTopicId': ?routeTopicId,
      'staticRoutingEnrichments':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceTopicSpacesConfigurationStaticRoutingEnrichment>,
            List<Map<String, dynamic>>
          >(
            staticRoutingEnrichments,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceTopicSpacesConfigurationStaticRoutingEnrichment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeAuthenticationNameSources: pulumi.decodeOptionalInput(
        map['alternativeAuthenticationNameSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dynamicRoutingEnrichments: pulumi.decodeOptionalInput(
        map['dynamicRoutingEnrichments'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceTopicSpacesConfigurationDynamicRoutingEnrichment.fromMap,
        ),
      ),
      maximumClientSessionsPerAuthenticationName: pulumi.decodeOptionalInput(
        map['maximumClientSessionsPerAuthenticationName'],
        pulumi.decodeInt,
      ),
      maximumSessionExpiryInHours: pulumi.decodeOptionalInput(
        map['maximumSessionExpiryInHours'],
        pulumi.decodeInt,
      ),
      routeTopicId: pulumi.decodeOptionalInput(
        map['routeTopicId'],
        pulumi.decodeString,
      ),
      staticRoutingEnrichments: pulumi.decodeOptionalInput(
        map['staticRoutingEnrichments'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceTopicSpacesConfigurationStaticRoutingEnrichment.fromMap,
        ),
      ),
    );
  }
}
