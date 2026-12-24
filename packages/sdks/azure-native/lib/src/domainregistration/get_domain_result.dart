// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_name_response.dart';

/// Result data returned by getDomain.
class GetDomainResult {
  final String? authCode;

  /// &lt;code&gt;true&lt;/code&gt; if the domain should be automatically renewed; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? autoRenew;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Domain creation timestamp.
  final String? createdTime;

  /// Current DNS type
  final String? dnsType;

  /// Azure DNS Zone to use
  final String? dnsZoneId;

  /// Reasons why domain is not renewable.
  final List<String>? domainNotRenewableReasons;

  /// Domain expiration timestamp.
  final String? expirationTime;

  /// Resource Id.
  final String? id;

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final String? kind;

  /// Timestamp when the domain was renewed last time.
  final String? lastRenewedTime;

  /// Resource Location.
  final String? location;

  /// All hostnames derived from the domain and assigned to Azure resources.
  final List<HostNameResponse>? managedHostNames;

  /// Resource Name.
  final String? name;

  /// Name servers.
  final List<String>? nameServers;

  /// &lt;code&gt;true&lt;/code&gt; if domain privacy is enabled for this domain; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? privacy;

  /// Domain provisioning state.
  final String? provisioningState;

  /// &lt;code&gt;true&lt;/code&gt; if Azure can assign this domain to App Service apps; otherwise, &lt;code&gt;false&lt;/code&gt;. This value will be &lt;code&gt;true&lt;/code&gt; if domain registration status is active and
  /// it is hosted on name servers Azure has programmatic access to.
  final bool? readyForDnsRecordManagement;

  /// Domain registration status.
  final String? registrationStatus;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Target DNS type (would be used for migration)
  final String? targetDnsType;

  /// Resource type.
  final String? type;

  /// Creates a new [GetDomainResult].
  /// [authCode] Optional.
  /// [autoRenew] &lt;code&gt;true&lt;/code&gt; if the domain should be automatically renewed; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [createdTime] Domain creation timestamp.
  /// [dnsType] Current DNS type
  /// [dnsZoneId] Azure DNS Zone to use
  /// [domainNotRenewableReasons] Reasons why domain is not renewable.
  /// [expirationTime] Domain expiration timestamp.
  /// [id] Resource Id.
  /// [kind] Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  /// [lastRenewedTime] Timestamp when the domain was renewed last time.
  /// [location] Resource Location.
  /// [managedHostNames] All hostnames derived from the domain and assigned to Azure resources.
  /// [name] Resource Name.
  /// [nameServers] Name servers.
  /// [privacy] &lt;code&gt;true&lt;/code&gt; if domain privacy is enabled for this domain; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [provisioningState] Domain provisioning state.
  /// [readyForDnsRecordManagement] &lt;code&gt;true&lt;/code&gt; if Azure can assign this domain to App Service apps; otherwise, &lt;code&gt;false&lt;/code&gt;. This value will be &lt;code&gt;true&lt;/code&gt; if domain registration status is active and
  /// [registrationStatus] Domain registration status.
  /// [tags] Resource tags.
  /// [targetDnsType] Target DNS type (would be used for migration)
  /// [type] Resource type.
  new({
    this.authCode,
    bool? autoRenew,
    this.azureApiVersion,
    this.createdTime,
    this.dnsType,
    this.dnsZoneId,
    this.domainNotRenewableReasons,
    this.expirationTime,
    this.id,
    this.kind,
    this.lastRenewedTime,
    this.location,
    this.managedHostNames,
    this.name,
    this.nameServers,
    this.privacy,
    this.provisioningState,
    this.readyForDnsRecordManagement,
    this.registrationStatus,
    this.tags,
    this.targetDnsType,
    this.type,
  }) : autoRenew = autoRenew ?? true;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCode': ?authCode,
      'autoRenew': ?autoRenew,
      'azureApiVersion': ?azureApiVersion,
      'createdTime': ?createdTime,
      'dnsType': ?dnsType,
      'dnsZoneId': ?dnsZoneId,
      'domainNotRenewableReasons': ?domainNotRenewableReasons,
      'expirationTime': ?expirationTime,
      'id': ?id,
      'kind': ?kind,
      'lastRenewedTime': ?lastRenewedTime,
      'location': ?location,
      'managedHostNames': ?switch (managedHostNames) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<HostNameResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'nameServers': ?nameServers,
      'privacy': ?privacy,
      'provisioningState': ?provisioningState,
      'readyForDnsRecordManagement': ?readyForDnsRecordManagement,
      'registrationStatus': ?registrationStatus,
      'tags': ?tags,
      'targetDnsType': ?targetDnsType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCode: pulumi.decodeOptional(map['authCode'], pulumi.decodeString),
      autoRenew: pulumi.decodeOptional(map['autoRenew'], pulumi.decodeBool),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      dnsType: pulumi.decodeOptional(map['dnsType'], pulumi.decodeString),
      dnsZoneId: pulumi.decodeOptional(map['dnsZoneId'], pulumi.decodeString),
      domainNotRenewableReasons: pulumi.decodeOptional(
        map['domainNotRenewableReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastRenewedTime: pulumi.decodeOptional(
        map['lastRenewedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedHostNames: pulumi.decodeOptional(
        map['managedHostNames'],
        (value) => pulumi.decodeObjectList(value, HostNameResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privacy: pulumi.decodeOptional(map['privacy'], pulumi.decodeBool),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      readyForDnsRecordManagement: pulumi.decodeOptional(
        map['readyForDnsRecordManagement'],
        pulumi.decodeBool,
      ),
      registrationStatus: pulumi.decodeOptional(
        map['registrationStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDnsType: pulumi.decodeOptional(
        map['targetDnsType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
