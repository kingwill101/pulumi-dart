// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_contacts.dart';
import 'google_cloud_datacatalog_v1_entry_overview.dart';

/// Business Context of the entry.
class const GoogleCloudDatacatalogV1BusinessContext({
  /// Contact people for the entry.
  final pulumi.Input<GoogleCloudDatacatalogV1Contacts?>? contacts,

  /// Entry overview fields for rich text descriptions of entries.
  final pulumi.Input<GoogleCloudDatacatalogV1EntryOverview?>? entryOverview,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contacts':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1Contacts,
            Map<String, dynamic>
          >(contacts, (value) => value.toMap()),
      'entryOverview':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1EntryOverview,
            Map<String, dynamic>
          >(entryOverview, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contacts: pulumi.decodeOptionalObjectInput(
        map['contacts'],
        GoogleCloudDatacatalogV1Contacts.fromMap,
      ),
      entryOverview: pulumi.decodeOptionalObjectInput(
        map['entryOverview'],
        GoogleCloudDatacatalogV1EntryOverview.fromMap,
      ),
    );
  }
}
