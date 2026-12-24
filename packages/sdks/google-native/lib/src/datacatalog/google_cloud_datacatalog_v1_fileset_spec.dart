// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_dataplex_fileset_spec.dart';

/// Specification that applies to a fileset. Valid only for entries with the 'FILESET' type.
class const GoogleCloudDatacatalogV1FilesetSpec({
  /// Fields specific to a Dataplex fileset and present only in the Dataplex fileset entries.
  final pulumi.Input<GoogleCloudDatacatalogV1DataplexFilesetSpec?>?
  dataplexFileset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataplexFileset':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1DataplexFilesetSpec,
            Map<String, dynamic>
          >(dataplexFileset, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataplexFileset: pulumi.decodeOptionalObjectInput(
        map['dataplexFileset'],
        GoogleCloudDatacatalogV1DataplexFilesetSpec.fromMap,
      ),
    );
  }
}
