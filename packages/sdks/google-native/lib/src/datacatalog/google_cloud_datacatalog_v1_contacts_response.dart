// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_contacts_person_response.dart';

/// Contact people for the entry.
class const GoogleCloudDatacatalogV1ContactsResponse({
  /// The list of contact people for the entry.
  required final pulumi.Input<
    List<GoogleCloudDatacatalogV1ContactsPersonResponse>
  >
  people,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'people':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatacatalogV1ContactsPersonResponse>,
            List<Map<String, dynamic>>
          >(
            people,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1ContactsPersonResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      people: pulumi.decodeInput(
        map['people'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1ContactsPersonResponse.fromMap,
        ),
      ),
    );
  }
}
