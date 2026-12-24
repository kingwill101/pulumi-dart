// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_result_profile_field_profile_info_response.dart';

/// A field within a table.
class const GoogleCloudDataplexV1DataProfileResultProfileFieldResponse({
  /// The mode of the field. Possible values include: REQUIRED, if it is a required field. NULLABLE, if it is an optional field. REPEATED, if it is a repeated field.
  required final pulumi.Input<String> mode,

  /// The name of the field.
  required final pulumi.Input<String> name,

  /// Profile information for the corresponding field.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoResponse
  >
  profile,

  /// The data type retrieved from the schema of the data source. For instance, for a BigQuery native table, it is the BigQuery Table Schema (https://cloud.google.com/bigquery/docs/reference/rest/v2/tables#tablefieldschema). For a Dataplex Entity, it is the Entity Schema (https://cloud.google.com/dataplex/docs/reference/rpc/google.cloud.dataplex.v1#type_3).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': mode,
      'name': name,
      'profile':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoResponse,
            Map<String, dynamic>
          >(profile, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      profile: pulumi.decodeObjectInput(
        map['profile'],
        GoogleCloudDataplexV1DataProfileResultProfileFieldProfileInfoResponse
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
