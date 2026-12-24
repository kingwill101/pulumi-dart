// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGateway.
class const GetGatewayResult({
  final List<String>? addresses,
  final bool? allPorts,
  final bool? allowGlobalAccess,
  final List<String>? certificateUrls,
  final String? createTime,
  final bool? deleteSwgAutogenRouterOnDestroy,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final String? envoyHeaders,
  final String? gatewaySecurityPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipVersion,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? network,
  final List<int>? ports,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? routingMode,
  final String? scope,
  final String? selfLink,
  final String? serverTlsPolicy,
  final String? subnetwork,
  final String? type,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?addresses,
      'allPorts': ?allPorts,
      'allowGlobalAccess': ?allowGlobalAccess,
      'certificateUrls': ?certificateUrls,
      'createTime': ?createTime,
      'deleteSwgAutogenRouterOnDestroy': ?deleteSwgAutogenRouterOnDestroy,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'envoyHeaders': ?envoyHeaders,
      'gatewaySecurityPolicy': ?gatewaySecurityPolicy,
      'id': ?id,
      'ipVersion': ?ipVersion,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'network': ?network,
      'ports': ?ports,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'routingMode': ?routingMode,
      'scope': ?scope,
      'selfLink': ?selfLink,
      'serverTlsPolicy': ?serverTlsPolicy,
      'subnetwork': ?subnetwork,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptional(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allPorts: pulumi.decodeOptional(map['allPorts'], pulumi.decodeBool),
      allowGlobalAccess: pulumi.decodeOptional(
        map['allowGlobalAccess'],
        pulumi.decodeBool,
      ),
      certificateUrls: pulumi.decodeOptional(
        map['certificateUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteSwgAutogenRouterOnDestroy: pulumi.decodeOptional(
        map['deleteSwgAutogenRouterOnDestroy'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      envoyHeaders: pulumi.decodeOptional(
        map['envoyHeaders'],
        pulumi.decodeString,
      ),
      gatewaySecurityPolicy: pulumi.decodeOptional(
        map['gatewaySecurityPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipVersion: pulumi.decodeOptional(map['ipVersion'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      ports: pulumi.decodeOptional(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      routingMode: pulumi.decodeOptional(
        map['routingMode'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serverTlsPolicy: pulumi.decodeOptional(
        map['serverTlsPolicy'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
