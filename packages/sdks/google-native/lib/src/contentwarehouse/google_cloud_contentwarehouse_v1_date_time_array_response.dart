// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_date_time_response.dart';

/// DateTime values.
class const GoogleCloudContentwarehouseV1DateTimeArrayResponse({
  /// List of datetime values. Both OffsetDateTime and ZonedDateTime are supported.
  required final pulumi.Input<List<GoogleTypeDateTimeResponse>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'values':
          pulumi.Input.mapInputValue<
            List<GoogleTypeDateTimeResponse>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleTypeDateTimeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeInput(
        map['values'],
        (value) =>
            pulumi.decodeObjectList(value, GoogleTypeDateTimeResponse.fromMap),
      ),
    );
  }
}
