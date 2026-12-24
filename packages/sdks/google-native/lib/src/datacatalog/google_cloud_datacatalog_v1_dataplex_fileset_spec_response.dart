// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_dataplex_spec_response.dart';

/// Entry specyfication for a Dataplex fileset.
class const GoogleCloudDatacatalogV1DataplexFilesetSpecResponse({
  /// Common Dataplex fields.
  required final pulumi.Input<GoogleCloudDatacatalogV1DataplexSpecResponse>
  dataplexSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataplexSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1DataplexSpecResponse,
            Map<String, dynamic>
          >(dataplexSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataplexSpec: pulumi.decodeObjectInput(
        map['dataplexSpec'],
        GoogleCloudDatacatalogV1DataplexSpecResponse.fromMap,
      ),
    );
  }
}
