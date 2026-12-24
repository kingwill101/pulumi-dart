// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'offer_detail_response.dart';
import 'system_data_response.dart';
import 'user_detail_response.dart';

/// Result data returned by getOrganization.
class const GetOrganizationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation time of the resource.
  final String? createdTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Confluent offer detail
  final OfferDetailResponse? offerDetail,

  /// Id of the Confluent organization.
  final String? organizationId,

  /// Provision states for confluent RP
  final String? provisioningState,

  /// SSO url for the Confluent organization.
  final String? ssoUrl,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Subscriber detail
  final UserDetailResponse? userDetail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdTime': ?createdTime,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'offerDetail': ?offerDetail?.toMap(),
      'organizationId': ?organizationId,
      'provisioningState': ?provisioningState,
      'ssoUrl': ?ssoUrl,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'userDetail': ?userDetail?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offerDetail: pulumi.decodeNullableObject(
        map['offerDetail'],
        OfferDetailResponse.fromMap,
      ),
      organizationId: pulumi.decodeOptional(
        map['organizationId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ssoUrl: pulumi.decodeOptional(map['ssoUrl'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userDetail: pulumi.decodeNullableObject(
        map['userDetail'],
        UserDetailResponse.fromMap,
      ),
    );
  }
}
