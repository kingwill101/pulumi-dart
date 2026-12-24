// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegisteredAsn.
class const GetRegisteredAsnResult({
  /// The customer's ASN from which traffic originates.
  final int? asn,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ID of the resource.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// The peering service prefix key that is to be shared with the customer.
  final String? peeringServicePrefixKey,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'peeringServicePrefixKey': ?peeringServicePrefixKey,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptional(map['asn'], pulumi.decodeInt),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringServicePrefixKey: pulumi.decodeOptional(
        map['peeringServicePrefixKey'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
