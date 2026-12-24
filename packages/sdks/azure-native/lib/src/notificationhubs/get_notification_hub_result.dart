// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adm_credential_response.dart';
import 'apns_credential_response.dart';
import 'baidu_credential_response.dart';
import 'browser_credential_response.dart';
import 'fcm_v1_credential_response.dart';
import 'gcm_credential_response.dart';
import 'mpns_credential_response.dart';
import 'shared_access_authorization_rule_properties_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';
import 'wns_credential_response.dart';
import 'xiaomi_credential_response.dart';

/// Result data returned by getNotificationHub.
class const GetNotificationHubResult({
  /// Description of a NotificationHub AdmCredential.
  final AdmCredentialResponse? admCredential,

  /// Description of a NotificationHub ApnsCredential.
  final ApnsCredentialResponse? apnsCredential,

  /// Gets or sets the AuthorizationRules of the created NotificationHub
  final List<SharedAccessAuthorizationRulePropertiesResponse>?
  authorizationRules,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of a NotificationHub BaiduCredential.
  final BaiduCredentialResponse? baiduCredential,

  /// Description of a NotificationHub BrowserCredential.
  final BrowserCredentialResponse? browserCredential,
  final double? dailyMaxActiveDevices,

  /// Description of a NotificationHub FcmV1Credential.
  final FcmV1CredentialResponse? fcmV1Credential,

  /// Description of a NotificationHub GcmCredential.
  final GcmCredentialResponse? gcmCredential,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Description of a NotificationHub MpnsCredential.
  final MpnsCredentialResponse? mpnsCredential,

  /// The name of the resource
  final String? name,

  /// Gets or sets the RegistrationTtl of the created NotificationHub
  final String? registrationTtl,

  /// The Sku description for a namespace
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Description of a NotificationHub WnsCredential.
  final WnsCredentialResponse? wnsCredential,

  /// Description of a NotificationHub XiaomiCredential.
  final XiaomiCredentialResponse? xiaomiCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admCredential': ?admCredential?.toMap(),
      'apnsCredential': ?apnsCredential?.toMap(),
      'authorizationRules': ?switch (authorizationRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SharedAccessAuthorizationRulePropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'baiduCredential': ?baiduCredential?.toMap(),
      'browserCredential': ?browserCredential?.toMap(),
      'dailyMaxActiveDevices': ?dailyMaxActiveDevices,
      'fcmV1Credential': ?fcmV1Credential?.toMap(),
      'gcmCredential': ?gcmCredential?.toMap(),
      'id': ?id,
      'location': ?location,
      'mpnsCredential': ?mpnsCredential?.toMap(),
      'name': ?name,
      'registrationTtl': ?registrationTtl,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'wnsCredential': ?wnsCredential?.toMap(),
      'xiaomiCredential': ?xiaomiCredential?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admCredential: pulumi.decodeNullableObject(
        map['admCredential'],
        AdmCredentialResponse.fromMap,
      ),
      apnsCredential: pulumi.decodeNullableObject(
        map['apnsCredential'],
        ApnsCredentialResponse.fromMap,
      ),
      authorizationRules: pulumi.decodeOptional(
        map['authorizationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedAccessAuthorizationRulePropertiesResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      baiduCredential: pulumi.decodeNullableObject(
        map['baiduCredential'],
        BaiduCredentialResponse.fromMap,
      ),
      browserCredential: pulumi.decodeNullableObject(
        map['browserCredential'],
        BrowserCredentialResponse.fromMap,
      ),
      dailyMaxActiveDevices: pulumi.decodeOptional(
        map['dailyMaxActiveDevices'],
        pulumi.decodeNumber,
      ),
      fcmV1Credential: pulumi.decodeNullableObject(
        map['fcmV1Credential'],
        FcmV1CredentialResponse.fromMap,
      ),
      gcmCredential: pulumi.decodeNullableObject(
        map['gcmCredential'],
        GcmCredentialResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mpnsCredential: pulumi.decodeNullableObject(
        map['mpnsCredential'],
        MpnsCredentialResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      registrationTtl: pulumi.decodeOptional(
        map['registrationTtl'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      wnsCredential: pulumi.decodeNullableObject(
        map['wnsCredential'],
        WnsCredentialResponse.fromMap,
      ),
      xiaomiCredential: pulumi.decodeNullableObject(
        map['xiaomiCredential'],
        XiaomiCredentialResponse.fromMap,
      ),
    );
  }
}
