// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegisteredPrefix.
class const GetRegisteredPrefixResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The error message associated with the validation state, if any.
  final String? errorMessage,

  /// The ID of the resource.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// The peering service prefix key that is to be shared with the customer.
  final String? peeringServicePrefixKey,

  /// The customer's prefix from which traffic originates.
  final String? prefix,

  /// The prefix validation state.
  final String? prefixValidationState,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'errorMessage': ?errorMessage,
      'id': ?id,
      'name': ?name,
      'peeringServicePrefixKey': ?peeringServicePrefixKey,
      'prefix': ?prefix,
      'prefixValidationState': ?prefixValidationState,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringServicePrefixKey: pulumi.decodeOptional(
        map['peeringServicePrefixKey'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      prefixValidationState: pulumi.decodeOptional(
        map['prefixValidationState'],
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
