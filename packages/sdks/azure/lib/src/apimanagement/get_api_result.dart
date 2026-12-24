// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_subscription_key_parameter_name.dart';

/// Result data returned by getApi.
class const GetApiResult({
  final String? apiManagementName,

  /// A description of the API Management API, which may include HTML formatting tags.
  final String? description,

  /// The display name of the API.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Is this the current API Revision?
  final bool? isCurrent,

  /// Is this API Revision online/accessible via the Gateway?
  final bool? isOnline,
  final String? name,

  /// The Path for this API Management API.
  final String? path,

  /// A list of protocols the operations in this API can be invoked.
  final List<String>? protocols,
  final String? resourceGroupName,
  final String? revision,

  /// Absolute URL of the backend service implementing this API.
  final String? serviceUrl,

  /// Should this API expose a SOAP frontend, rather than a HTTP frontend?
  final bool? soapPassThrough,

  /// A `subscriptionKeyParameterNames` block as documented below.
  final List<GetApiSubscriptionKeyParameterName>? subscriptionKeyParameterNames,

  /// Should this API require a subscription key?
  final bool? subscriptionRequired,

  /// The Version number of this API, if this API is versioned.
  final String? version,

  /// The ID of the Version Set which this API is associated with.
  final String? versionSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'isCurrent': ?isCurrent,
      'isOnline': ?isOnline,
      'name': ?name,
      'path': ?path,
      'protocols': ?protocols,
      'resourceGroupName': ?resourceGroupName,
      'revision': ?revision,
      'serviceUrl': ?serviceUrl,
      'soapPassThrough': ?soapPassThrough,
      'subscriptionKeyParameterNames': ?switch (subscriptionKeyParameterNames) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApiSubscriptionKeyParameterName,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subscriptionRequired': ?subscriptionRequired,
      'version': ?version,
      'versionSetId': ?versionSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptional(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isCurrent: pulumi.decodeOptional(map['isCurrent'], pulumi.decodeBool),
      isOnline: pulumi.decodeOptional(map['isOnline'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      protocols: pulumi.decodeOptional(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeString),
      serviceUrl: pulumi.decodeOptional(map['serviceUrl'], pulumi.decodeString),
      soapPassThrough: pulumi.decodeOptional(
        map['soapPassThrough'],
        pulumi.decodeBool,
      ),
      subscriptionKeyParameterNames: pulumi.decodeOptional(
        map['subscriptionKeyParameterNames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApiSubscriptionKeyParameterName.fromMap,
        ),
      ),
      subscriptionRequired: pulumi.decodeOptional(
        map['subscriptionRequired'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionSetId: pulumi.decodeOptional(
        map['versionSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
