// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adm_credential.dart';
import 'apns_credential.dart';
import 'baidu_credential.dart';
import 'browser_credential.dart';
import 'fcm_v1_credential.dart';
import 'gcm_credential.dart';
import 'mpns_credential.dart';
import 'sku.dart';
import 'wns_credential.dart';
import 'xiaomi_credential.dart';

/// {@template pulumi_notificationhubs_notification_hub_args_doc}
/// The set of arguments for NotificationHub.
/// {@endtemplate}
/// {@macro pulumi_notificationhubs_notification_hub_args_doc}
class const NotificationHubArgs({
  /// Description of a NotificationHub AdmCredential.
  final pulumi.Input<AdmCredential?>? admCredential,

  /// Description of a NotificationHub ApnsCredential.
  final pulumi.Input<ApnsCredential?>? apnsCredential,

  /// Description of a NotificationHub BaiduCredential.
  final pulumi.Input<BaiduCredential?>? baiduCredential,

  /// Description of a NotificationHub BrowserCredential.
  final pulumi.Input<BrowserCredential?>? browserCredential,

  /// Description of a NotificationHub FcmV1Credential.
  final pulumi.Input<FcmV1Credential?>? fcmV1Credential,

  /// Description of a NotificationHub GcmCredential.
  final pulumi.Input<GcmCredential?>? gcmCredential,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Description of a NotificationHub MpnsCredential.
  final pulumi.Input<MpnsCredential?>? mpnsCredential,

  /// Gets or sets the NotificationHub name.
  final pulumi.Input<String?>? name,

  /// Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Notification Hub name
  final pulumi.Input<String?>? notificationHubName,

  /// Gets or sets the RegistrationTtl of the created NotificationHub
  final pulumi.Input<String?>? registrationTtl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Sku description for a namespace
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Description of a NotificationHub WnsCredential.
  final pulumi.Input<WnsCredential?>? wnsCredential,

  /// Description of a NotificationHub XiaomiCredential.
  final pulumi.Input<XiaomiCredential?>? xiaomiCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admCredential':
          ?pulumi.Input.mapOptionalInputValue<
            AdmCredential,
            Map<String, dynamic>
          >(admCredential, (value) => value.toMap()),
      'apnsCredential':
          ?pulumi.Input.mapOptionalInputValue<
            ApnsCredential,
            Map<String, dynamic>
          >(apnsCredential, (value) => value.toMap()),
      'baiduCredential':
          ?pulumi.Input.mapOptionalInputValue<
            BaiduCredential,
            Map<String, dynamic>
          >(baiduCredential, (value) => value.toMap()),
      'browserCredential':
          ?pulumi.Input.mapOptionalInputValue<
            BrowserCredential,
            Map<String, dynamic>
          >(browserCredential, (value) => value.toMap()),
      'fcmV1Credential':
          ?pulumi.Input.mapOptionalInputValue<
            FcmV1Credential,
            Map<String, dynamic>
          >(fcmV1Credential, (value) => value.toMap()),
      'gcmCredential':
          ?pulumi.Input.mapOptionalInputValue<
            GcmCredential,
            Map<String, dynamic>
          >(gcmCredential, (value) => value.toMap()),
      'location': ?location,
      'mpnsCredential':
          ?pulumi.Input.mapOptionalInputValue<
            MpnsCredential,
            Map<String, dynamic>
          >(mpnsCredential, (value) => value.toMap()),
      'name': ?name,
      'namespaceName': namespaceName,
      'notificationHubName': ?notificationHubName,
      'registrationTtl': ?registrationTtl,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'wnsCredential':
          ?pulumi.Input.mapOptionalInputValue<
            WnsCredential,
            Map<String, dynamic>
          >(wnsCredential, (value) => value.toMap()),
      'xiaomiCredential':
          ?pulumi.Input.mapOptionalInputValue<
            XiaomiCredential,
            Map<String, dynamic>
          >(xiaomiCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admCredential: pulumi.decodeOptionalObjectInput(
        map['admCredential'],
        AdmCredential.fromMap,
      ),
      apnsCredential: pulumi.decodeOptionalObjectInput(
        map['apnsCredential'],
        ApnsCredential.fromMap,
      ),
      baiduCredential: pulumi.decodeOptionalObjectInput(
        map['baiduCredential'],
        BaiduCredential.fromMap,
      ),
      browserCredential: pulumi.decodeOptionalObjectInput(
        map['browserCredential'],
        BrowserCredential.fromMap,
      ),
      fcmV1Credential: pulumi.decodeOptionalObjectInput(
        map['fcmV1Credential'],
        FcmV1Credential.fromMap,
      ),
      gcmCredential: pulumi.decodeOptionalObjectInput(
        map['gcmCredential'],
        GcmCredential.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mpnsCredential: pulumi.decodeOptionalObjectInput(
        map['mpnsCredential'],
        MpnsCredential.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      notificationHubName: pulumi.decodeOptionalInput(
        map['notificationHubName'],
        pulumi.decodeString,
      ),
      registrationTtl: pulumi.decodeOptionalInput(
        map['registrationTtl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      wnsCredential: pulumi.decodeOptionalObjectInput(
        map['wnsCredential'],
        WnsCredential.fromMap,
      ),
      xiaomiCredential: pulumi.decodeOptionalObjectInput(
        map['xiaomiCredential'],
        XiaomiCredential.fromMap,
      ),
    );
  }
}
