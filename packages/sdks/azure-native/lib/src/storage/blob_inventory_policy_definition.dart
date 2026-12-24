// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_inventory_policy_filter.dart';

/// An object that defines the blob inventory rule.
class const BlobInventoryPolicyDefinition({
  /// An object that defines the filter set.
  final pulumi.Input<BlobInventoryPolicyFilter?>? filters,

  /// This is a required field, it specifies the format for the inventory files.
  required final pulumi.Input<dynamic> format,

  /// This is a required field. This field specifies the scope of the inventory created either at the blob or container level.
  required final pulumi.Input<dynamic> objectType,

  /// This is a required field. This field is used to schedule an inventory formation.
  required final pulumi.Input<dynamic> schedule,

  /// This is a required field. This field specifies the fields and properties of the object to be included in the inventory. The Schema field value 'Name' is always required. The valid values for this field for the 'Blob' definition.objectType include 'Name, Creation-Time, Last-Modified, Content-Length, Content-MD5, BlobType, AccessTier, AccessTierChangeTime, AccessTierInferred, Tags, Expiry-Time, hdi_isfolder, Owner, Group, Permissions, Acl, Snapshot, VersionId, IsCurrentVersion, Metadata, LastAccessTime, Tags, Etag, ContentType, ContentEncoding, ContentLanguage, ContentCRC64, CacheControl, ContentDisposition, LeaseStatus, LeaseState, LeaseDuration, ServerEncrypted, Deleted, DeletionId, DeletedTime, RemainingRetentionDays, ImmutabilityPolicyUntilDate, ImmutabilityPolicyMode, LegalHold, CopyId, CopyStatus, CopySource, CopyProgress, CopyCompletionTime, CopyStatusDescription, CustomerProvidedKeySha256, RehydratePriority, ArchiveStatus, XmsBlobSequenceNumber, EncryptionScope, IncrementalCopy, TagCount'. For Blob object type schema field value 'DeletedTime' is applicable only for Hns enabled accounts. The valid values for 'Container' definition.objectType include 'Name, Last-Modified, Metadata, LeaseStatus, LeaseState, LeaseDuration, PublicAccess, HasImmutabilityPolicy, HasLegalHold, Etag, DefaultEncryptionScope, DenyEncryptionScopeOverride, ImmutableStorageWithVersioningEnabled, Deleted, Version, DeletedTime, RemainingRetentionDays'. Schema field values 'Expiry-Time, hdi_isfolder, Owner, Group, Permissions, Acl, DeletionId' are valid only for Hns enabled accounts.Schema field values 'Tags, TagCount' are only valid for Non-Hns accounts.
  required final pulumi.Input<List<String>> schemaFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            BlobInventoryPolicyFilter,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
      'format': format,
      'objectType': objectType,
      'schedule': schedule,
      'schemaFields': schemaFields,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        BlobInventoryPolicyFilter.fromMap,
      ),
      format: pulumi.decodeInput(map['format'], (value) => value),
      objectType: pulumi.decodeInput(map['objectType'], (value) => value),
      schedule: pulumi.decodeInput(map['schedule'], (value) => value),
      schemaFields: pulumi.decodeInput(
        map['schemaFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
