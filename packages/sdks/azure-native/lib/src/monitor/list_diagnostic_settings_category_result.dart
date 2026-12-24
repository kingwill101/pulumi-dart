// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_settings_category_resource_response.dart';

/// Result data returned by listDiagnosticSettingsCategory.
class const ListDiagnosticSettingsCategoryResult({
  /// The URL to get the next set of results.
  final String? nextLink,

  /// The collection of diagnostic settings category resources.
  final List<DiagnosticSettingsCategoryResourceResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DiagnosticSettingsCategoryResourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticSettingsCategoryResourceResponse.fromMap,
        ),
      ),
    );
  }
}
