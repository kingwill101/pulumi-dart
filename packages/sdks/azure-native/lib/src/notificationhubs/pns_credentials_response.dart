// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adm_credential_response.dart';
import 'apns_credential_response.dart';
import 'baidu_credential_response.dart';
import 'browser_credential_response.dart';
import 'fcm_v1_credential_response.dart';
import 'gcm_credential_response.dart';
import 'mpns_credential_response.dart';
import 'wns_credential_response.dart';
import 'xiaomi_credential_response.dart';

/// Collection of Notification Hub or Notification Hub Namespace PNS credentials.
class const PnsCredentialsResponse({
  /// Description of a NotificationHub AdmCredential.
  final pulumi.Input<AdmCredentialResponse?>? admCredential,

  /// Description of a NotificationHub ApnsCredential.
  final pulumi.Input<ApnsCredentialResponse?>? apnsCredential,

  /// Description of a NotificationHub BaiduCredential.
  final pulumi.Input<BaiduCredentialResponse?>? baiduCredential,

  /// Description of a NotificationHub BrowserCredential.
  final pulumi.Input<BrowserCredentialResponse?>? browserCredential,

  /// Description of a NotificationHub FcmV1Credential.
  final pulumi.Input<FcmV1CredentialResponse?>? fcmV1Credential,

  /// Description of a NotificationHub GcmCredential.
  final pulumi.Input<GcmCredentialResponse?>? gcmCredential,

  /// Description of a NotificationHub MpnsCredential.
  final pulumi.Input<MpnsCredentialResponse?>? mpnsCredential,

  /// Description of a NotificationHub WnsCredential.
  final pulumi.Input<WnsCredentialResponse?>? wnsCredential,

  /// Description of a NotificationHub XiaomiCredential.
  final pulumi.Input<XiaomiCredentialResponse?>? xiaomiCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admCredential':
          ?pulumi.Input.mapOptionalInputValue<
            AdmCredentialResponse,
            Map<String, dynamic>
          >(admCredential, (value) => value.toMap()),
      'apnsCredential':
          ?pulumi.Input.mapOptionalInputValue<
            ApnsCredentialResponse,
            Map<String, dynamic>
          >(apnsCredential, (value) => value.toMap()),
      'baiduCredential':
          ?pulumi.Input.mapOptionalInputValue<
            BaiduCredentialResponse,
            Map<String, dynamic>
          >(baiduCredential, (value) => value.toMap()),
      'browserCredential':
          ?pulumi.Input.mapOptionalInputValue<
            BrowserCredentialResponse,
            Map<String, dynamic>
          >(browserCredential, (value) => value.toMap()),
      'fcmV1Credential':
          ?pulumi.Input.mapOptionalInputValue<
            FcmV1CredentialResponse,
            Map<String, dynamic>
          >(fcmV1Credential, (value) => value.toMap()),
      'gcmCredential':
          ?pulumi.Input.mapOptionalInputValue<
            GcmCredentialResponse,
            Map<String, dynamic>
          >(gcmCredential, (value) => value.toMap()),
      'mpnsCredential':
          ?pulumi.Input.mapOptionalInputValue<
            MpnsCredentialResponse,
            Map<String, dynamic>
          >(mpnsCredential, (value) => value.toMap()),
      'wnsCredential':
          ?pulumi.Input.mapOptionalInputValue<
            WnsCredentialResponse,
            Map<String, dynamic>
          >(wnsCredential, (value) => value.toMap()),
      'xiaomiCredential':
          ?pulumi.Input.mapOptionalInputValue<
            XiaomiCredentialResponse,
            Map<String, dynamic>
          >(xiaomiCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admCredential: pulumi.decodeOptionalObjectInput(
        map['admCredential'],
        AdmCredentialResponse.fromMap,
      ),
      apnsCredential: pulumi.decodeOptionalObjectInput(
        map['apnsCredential'],
        ApnsCredentialResponse.fromMap,
      ),
      baiduCredential: pulumi.decodeOptionalObjectInput(
        map['baiduCredential'],
        BaiduCredentialResponse.fromMap,
      ),
      browserCredential: pulumi.decodeOptionalObjectInput(
        map['browserCredential'],
        BrowserCredentialResponse.fromMap,
      ),
      fcmV1Credential: pulumi.decodeOptionalObjectInput(
        map['fcmV1Credential'],
        FcmV1CredentialResponse.fromMap,
      ),
      gcmCredential: pulumi.decodeOptionalObjectInput(
        map['gcmCredential'],
        GcmCredentialResponse.fromMap,
      ),
      mpnsCredential: pulumi.decodeOptionalObjectInput(
        map['mpnsCredential'],
        MpnsCredentialResponse.fromMap,
      ),
      wnsCredential: pulumi.decodeOptionalObjectInput(
        map['wnsCredential'],
        WnsCredentialResponse.fromMap,
      ),
      xiaomiCredential: pulumi.decodeOptionalObjectInput(
        map['xiaomiCredential'],
        XiaomiCredentialResponse.fromMap,
      ),
    );
  }
}
