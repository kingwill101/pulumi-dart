// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_dataplex_fileset_spec_response.dart';

/// Specification that applies to a fileset. Valid only for entries with the 'FILESET' type.
class const GoogleCloudDatacatalogV1FilesetSpecResponse({
  /// Fields specific to a Dataplex fileset and present only in the Dataplex fileset entries.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1DataplexFilesetSpecResponse
  >
  dataplexFileset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataplexFileset':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1DataplexFilesetSpecResponse,
            Map<String, dynamic>
          >(dataplexFileset, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataplexFileset: pulumi.decodeObjectInput(
        map['dataplexFileset'],
        GoogleCloudDatacatalogV1DataplexFilesetSpecResponse.fromMap,
      ),
    );
  }
}
