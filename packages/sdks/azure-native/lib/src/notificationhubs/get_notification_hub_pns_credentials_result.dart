// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adm_credential_response.dart';
import 'apns_credential_response.dart';
import 'baidu_credential_response.dart';
import 'browser_credential_response.dart';
import 'fcm_v1_credential_response.dart';
import 'gcm_credential_response.dart';
import 'mpns_credential_response.dart';
import 'system_data_response.dart';
import 'wns_credential_response.dart';
import 'xiaomi_credential_response.dart';

/// Result data returned by getNotificationHubPnsCredentials.
class const GetNotificationHubPnsCredentialsResult({
  /// Description of a NotificationHub AdmCredential.
  final AdmCredentialResponse? admCredential,

  /// Description of a NotificationHub ApnsCredential.
  final ApnsCredentialResponse? apnsCredential,

  /// Description of a NotificationHub BaiduCredential.
  final BaiduCredentialResponse? baiduCredential,

  /// Description of a NotificationHub BrowserCredential.
  final BrowserCredentialResponse? browserCredential,

  /// Description of a NotificationHub FcmV1Credential.
  final FcmV1CredentialResponse? fcmV1Credential,

  /// Description of a NotificationHub GcmCredential.
  final GcmCredentialResponse? gcmCredential,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Deprecated - only for compatibility.
  final String? location,

  /// Description of a NotificationHub MpnsCredential.
  final MpnsCredentialResponse? mpnsCredential,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Deprecated - only for compatibility.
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
      'baiduCredential': ?baiduCredential?.toMap(),
      'browserCredential': ?browserCredential?.toMap(),
      'fcmV1Credential': ?fcmV1Credential?.toMap(),
      'gcmCredential': ?gcmCredential?.toMap(),
      'id': ?id,
      'location': ?location,
      'mpnsCredential': ?mpnsCredential?.toMap(),
      'name': ?name,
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
      baiduCredential: pulumi.decodeNullableObject(
        map['baiduCredential'],
        BaiduCredentialResponse.fromMap,
      ),
      browserCredential: pulumi.decodeNullableObject(
        map['browserCredential'],
        BrowserCredentialResponse.fromMap,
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
