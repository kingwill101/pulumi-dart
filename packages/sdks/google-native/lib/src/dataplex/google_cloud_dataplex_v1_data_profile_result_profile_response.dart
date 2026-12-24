// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_result_profile_field_response.dart';

/// Contains name, type, mode and field type specific profile information.
class const GoogleCloudDataplexV1DataProfileResultProfileResponse({
  /// List of fields with structural and profile information for each field.
  required final pulumi.Input<
    List<GoogleCloudDataplexV1DataProfileResultProfileFieldResponse>
  >
  fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDataplexV1DataProfileResultProfileFieldResponse>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1DataProfileResultProfileFieldResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataProfileResultProfileFieldResponse.fromMap,
        ),
      ),
    );
  }
}
