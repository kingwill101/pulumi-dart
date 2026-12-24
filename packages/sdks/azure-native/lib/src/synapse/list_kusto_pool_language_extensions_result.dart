// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'language_extension_response.dart';

/// Result data returned by listKustoPoolLanguageExtensions.
class const ListKustoPoolLanguageExtensionsResult({
  /// The list of language extensions.
  final List<LanguageExtensionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LanguageExtensionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, LanguageExtensionResponse.fromMap),
      ),
    );
  }
}
