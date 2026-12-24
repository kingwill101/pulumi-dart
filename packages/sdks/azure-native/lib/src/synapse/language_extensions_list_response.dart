// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'language_extension_response.dart';

/// The list of language extension objects.
class const LanguageExtensionsListResponse({
  /// The list of language extensions.
  final pulumi.Input<List<LanguageExtensionResponse>?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            List<LanguageExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            value,
            (value) =>
                pulumi.Input.encodeList<
                  LanguageExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, LanguageExtensionResponse.fromMap),
      ),
    );
  }
}
