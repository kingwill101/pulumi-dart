// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_date_time.dart';

/// DateTime values.
class const GoogleCloudContentwarehouseV1DateTimeArray({
  /// List of datetime values. Both OffsetDateTime and ZonedDateTime are supported.
  final pulumi.Input<List<GoogleTypeDateTime>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleTypeDateTime>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleTypeDateTime,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(value, GoogleTypeDateTime.fromMap),
      ),
    );
  }
}
