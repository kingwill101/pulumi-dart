// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_dataplex_spec.dart';

/// Entry specyfication for a Dataplex fileset.
class const GoogleCloudDatacatalogV1DataplexFilesetSpec({
  /// Common Dataplex fields.
  final pulumi.Input<GoogleCloudDatacatalogV1DataplexSpec?>? dataplexSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataplexSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1DataplexSpec,
            Map<String, dynamic>
          >(dataplexSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataplexSpec: pulumi.decodeOptionalObjectInput(
        map['dataplexSpec'],
        GoogleCloudDatacatalogV1DataplexSpec.fromMap,
      ),
    );
  }
}
