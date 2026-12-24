// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_billing_info_format_response.dart';

/// Result data returned by getHub.
class const GetHubResult({
  /// API endpoint URL of the hub.
  final String? apiEndpoint,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Billing settings of the hub.
  final HubBillingInfoFormatResponse? hubBillingInfo,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Provisioning state of the hub.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The bit flags for enabled hub features. Bit 0 is set to 1 indicates graph is enabled, or disabled if set to 0. Bit 1 is set to 1 indicates the hub is disabled, or enabled if set to 0.
  final int? tenantFeatures,

  /// Resource type.
  final String? type,

  /// Web endpoint URL of the hub.
  final String? webEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint': ?apiEndpoint,
      'azureApiVersion': ?azureApiVersion,
      'hubBillingInfo': ?hubBillingInfo?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'tenantFeatures': ?tenantFeatures,
      'type': ?type,
      'webEndpoint': ?webEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeOptional(
        map['apiEndpoint'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hubBillingInfo: pulumi.decodeNullableObject(
        map['hubBillingInfo'],
        HubBillingInfoFormatResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantFeatures: pulumi.decodeOptional(
        map['tenantFeatures'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      webEndpoint: pulumi.decodeOptional(
        map['webEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
