// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_property_response.dart';
import 'system_data_response.dart';
import 'tls_cert_method_response.dart';

/// Result data returned by getBrokerListener.
class GetBrokerListenerResult {
  /// The flag for enabling Authentication rules on Listener Port.
  final bool? authenticationEnabled;

  /// The flag for enabling Authorization policies on Listener Port. false - AllowAll, true - Use Authorization resource rules if present.
  final bool? authorizationEnabled;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The k8s cr/resource reference of mq/broker.
  final String? brokerRef;

  /// Extended Location
  final ExtendedLocationPropertyResponse? extendedLocation;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// The node port to use on the Host node.
  final int? nodePort;

  /// The port to start Listening for connections on.
  final int? port;

  /// The status of the last operation.
  final String? provisioningState;

  /// The service name to expose Listener port on.
  final String? serviceName;

  /// The Kubernetes Service type to deploy for Listener.
  final String? serviceType;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Defines configuration of a TLS server certificate. NOTE Enum - Only one TLS Cert method is supported
  final TlsCertMethodResponse? tls;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetBrokerListenerResult].
  /// [authenticationEnabled] The flag for enabling Authentication rules on Listener Port.
  /// [authorizationEnabled] The flag for enabling Authorization policies on Listener Port. false - AllowAll, true - Use Authorization resource rules if present.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [brokerRef] The k8s cr/resource reference of mq/broker.
  /// [extendedLocation] Extended Location
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [nodePort] The node port to use on the Host node.
  /// [port] The port to start Listening for connections on.
  /// [provisioningState] The status of the last operation.
  /// [serviceName] The service name to expose Listener port on.
  /// [serviceType] The Kubernetes Service type to deploy for Listener.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [tls] Defines configuration of a TLS server certificate. NOTE Enum - Only one TLS Cert method is supported
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    bool? authenticationEnabled,
    bool? authorizationEnabled,
    this.azureApiVersion,
    this.brokerRef,
    this.extendedLocation,
    this.id,
    this.location,
    this.name,
    this.nodePort,
    this.port,
    this.provisioningState,
    String? serviceName,
    String? serviceType,
    this.systemData,
    this.tags,
    this.tls,
    this.type,
  }) : authenticationEnabled = authenticationEnabled ?? false,
       authorizationEnabled = authorizationEnabled ?? false,
       serviceName = serviceName ?? 'aio-mq-dmqtt-frontend',
       serviceType = serviceType ?? 'clusterIp';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationEnabled': ?authenticationEnabled,
      'authorizationEnabled': ?authorizationEnabled,
      'azureApiVersion': ?azureApiVersion,
      'brokerRef': ?brokerRef,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'nodePort': ?nodePort,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'serviceName': ?serviceName,
      'serviceType': ?serviceType,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tls': ?tls?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationEnabled: pulumi.decodeOptional(
        map['authenticationEnabled'],
        pulumi.decodeBool,
      ),
      authorizationEnabled: pulumi.decodeOptional(
        map['authorizationEnabled'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      brokerRef: pulumi.decodeOptional(map['brokerRef'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationPropertyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodePort: pulumi.decodeOptional(map['nodePort'], pulumi.decodeInt),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceType: pulumi.decodeOptional(
        map['serviceType'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tls: pulumi.decodeNullableObject(
        map['tls'],
        TlsCertMethodResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
