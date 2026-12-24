// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_contacts_person.dart';

/// Contact people for the entry.
class const GoogleCloudDatacatalogV1Contacts({
  /// The list of contact people for the entry.
  final pulumi.Input<List<GoogleCloudDatacatalogV1ContactsPerson>?>? people,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'people':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDatacatalogV1ContactsPerson>,
            List<Map<String, dynamic>>
          >(
            people,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1ContactsPerson,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      people: pulumi.decodeOptionalInput(
        map['people'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1ContactsPerson.fromMap,
        ),
      ),
    );
  }
}
