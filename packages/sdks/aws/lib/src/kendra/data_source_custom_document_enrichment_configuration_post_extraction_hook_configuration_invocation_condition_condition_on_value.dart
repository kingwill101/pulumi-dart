// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationConditionConditionOnValue({
  /// Date expressed as an ISO 8601 string. It is important for the time zone to be included in the ISO 8601 date-time format. As of this writing only UTC is supported. For example, `2012-03-25T12:30:10+00:00`.
  final pulumi.Input<String?>? dateValue,

  /// Long integer value.
  final pulumi.Input<int?>? longValue,

  /// List of strings.
  final pulumi.Input<List<String>?>? stringListValues,

  /// String, such as "department".
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateValue': ?dateValue,
      'longValue': ?longValue,
      'stringListValues': ?stringListValues,
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateValue: pulumi.decodeOptionalInput(
        map['dateValue'],
        pulumi.decodeString,
      ),
      longValue: pulumi.decodeOptionalInput(map['longValue'], pulumi.decodeInt),
      stringListValues: pulumi.decodeOptionalInput(
        map['stringListValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
