// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_blob_properties_container_delete_retention_policy.dart';
import 'account_blob_properties_cors_rule.dart';
import 'account_blob_properties_delete_retention_policy.dart';
import 'account_blob_properties_restore_policy.dart';

class const AccountBlobProperties({
  /// Is the blob service properties for change feed events enabled? Default to `false`.
  ///
  /// &gt; **Note:** This field cannot be configured when `kind` is set to `Storage` (V1).
  final pulumi.Input<bool?>? changeFeedEnabled,

  /// The duration of change feed events retention in days. The possible values are between 1 and 146000 days (400 years). Setting this to null (or omit this in the configuration file) indicates an infinite retention of the change feed.
  ///
  /// &gt; **Note:** This field cannot be configured when `kind` is set to `Storage` (V1).
  final pulumi.Input<int?>? changeFeedRetentionInDays,

  /// A `containerDeleteRetentionPolicy` block as defined below.
  final pulumi.Input<AccountBlobPropertiesContainerDeleteRetentionPolicy?>?
  containerDeleteRetentionPolicy,

  /// A `corsRule` block as defined below.
  final pulumi.Input<List<AccountBlobPropertiesCorsRule>?>? corsRules,

  /// The API Version which should be used by default for requests to the Data Plane API if an incoming request doesn't specify an API Version.
  final pulumi.Input<String?>? defaultServiceVersion,

  /// A `deleteRetentionPolicy` block as defined below.
  final pulumi.Input<AccountBlobPropertiesDeleteRetentionPolicy?>?
  deleteRetentionPolicy,

  /// Is the last access time based tracking enabled? Default to `false`.
  ///
  /// &gt; **Note:** This field cannot be configured when `kind` is set to `Storage` (V1).
  final pulumi.Input<bool?>? lastAccessTimeEnabled,

  /// A `restorePolicy` block as defined below. This must be used together with `deleteRetentionPolicy` set, `versioningEnabled` and `changeFeedEnabled` set to `true`.
  ///
  /// &gt; **Note:** This field cannot be configured when `kind` is set to `Storage` (V1).
  ///
  /// &gt; **Note:** `restorePolicy` can not be configured when `dnsEndpointType` is `AzureDnsZone`.
  final pulumi.Input<AccountBlobPropertiesRestorePolicy?>? restorePolicy,

  /// Is versioning enabled? Default to `false`.
  ///
  /// &gt; **Note:** This field cannot be configured when `kind` is set to `Storage` (V1).
  final pulumi.Input<bool?>? versioningEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeFeedEnabled': ?changeFeedEnabled,
      'changeFeedRetentionInDays': ?changeFeedRetentionInDays,
      'containerDeleteRetentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountBlobPropertiesContainerDeleteRetentionPolicy,
            Map<String, dynamic>
          >(containerDeleteRetentionPolicy, (value) => value.toMap()),
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountBlobPropertiesCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccountBlobPropertiesCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultServiceVersion': ?defaultServiceVersion,
      'deleteRetentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountBlobPropertiesDeleteRetentionPolicy,
            Map<String, dynamic>
          >(deleteRetentionPolicy, (value) => value.toMap()),
      'lastAccessTimeEnabled': ?lastAccessTimeEnabled,
      'restorePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AccountBlobPropertiesRestorePolicy,
            Map<String, dynamic>
          >(restorePolicy, (value) => value.toMap()),
      'versioningEnabled': ?versioningEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeFeedEnabled: pulumi.decodeOptionalInput(
        map['changeFeedEnabled'],
        pulumi.decodeBool,
      ),
      changeFeedRetentionInDays: pulumi.decodeOptionalInput(
        map['changeFeedRetentionInDays'],
        pulumi.decodeInt,
      ),
      containerDeleteRetentionPolicy: pulumi.decodeOptionalObjectInput(
        map['containerDeleteRetentionPolicy'],
        AccountBlobPropertiesContainerDeleteRetentionPolicy.fromMap,
      ),
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountBlobPropertiesCorsRule.fromMap,
        ),
      ),
      defaultServiceVersion: pulumi.decodeOptionalInput(
        map['defaultServiceVersion'],
        pulumi.decodeString,
      ),
      deleteRetentionPolicy: pulumi.decodeOptionalObjectInput(
        map['deleteRetentionPolicy'],
        AccountBlobPropertiesDeleteRetentionPolicy.fromMap,
      ),
      lastAccessTimeEnabled: pulumi.decodeOptionalInput(
        map['lastAccessTimeEnabled'],
        pulumi.decodeBool,
      ),
      restorePolicy: pulumi.decodeOptionalObjectInput(
        map['restorePolicy'],
        AccountBlobPropertiesRestorePolicy.fromMap,
      ),
      versioningEnabled: pulumi.decodeOptionalInput(
        map['versioningEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
