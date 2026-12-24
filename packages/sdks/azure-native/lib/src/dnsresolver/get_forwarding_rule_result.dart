// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'target_dns_server_response.dart';

/// Result data returned by getForwardingRule.
class const GetForwardingRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The domain name for the forwarding rule.
  final String? domainName,

  /// ETag of the forwarding rule.
  final String? etag,

  /// The state of forwarding rule.
  final String? forwardingRuleState,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Metadata attached to the forwarding rule.
  final Map<String, String>? metadata,

  /// The name of the resource
  final String? name,

  /// The current provisioning state of the forwarding rule. This is a read-only property and any attempt to set this value will be ignored.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// DNS servers to forward the DNS query to.
  final List<TargetDnsServerResponse>? targetDnsServers,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'domainName': ?domainName,
      'etag': ?etag,
      'forwardingRuleState': ?forwardingRuleState,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'targetDnsServers': ?switch (targetDnsServers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TargetDnsServerResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      forwardingRuleState: pulumi.decodeOptional(
        map['forwardingRuleState'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetDnsServers: pulumi.decodeOptional(
        map['targetDnsServers'],
        (value) =>
            pulumi.decodeObjectList(value, TargetDnsServerResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
