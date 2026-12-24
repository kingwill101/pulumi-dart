// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_contacts_response.dart';
import 'google_cloud_datacatalog_v1_entry_overview_response.dart';

/// Business Context of the entry.
class const GoogleCloudDatacatalogV1BusinessContextResponse({
  /// Contact people for the entry.
  required final pulumi.Input<GoogleCloudDatacatalogV1ContactsResponse>
  contacts,

  /// Entry overview fields for rich text descriptions of entries.
  required final pulumi.Input<GoogleCloudDatacatalogV1EntryOverviewResponse>
  entryOverview,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contacts':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1ContactsResponse,
            Map<String, dynamic>
          >(contacts, (value) => value.toMap()),
      'entryOverview':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1EntryOverviewResponse,
            Map<String, dynamic>
          >(entryOverview, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contacts: pulumi.decodeObjectInput(
        map['contacts'],
        GoogleCloudDatacatalogV1ContactsResponse.fromMap,
      ),
      entryOverview: pulumi.decodeObjectInput(
        map['entryOverview'],
        GoogleCloudDatacatalogV1EntryOverviewResponse.fromMap,
      ),
    );
  }
}
