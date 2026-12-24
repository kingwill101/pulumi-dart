// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProtectionSettingsInlineRedactionConfigurationInlineRedactionPatternRedactionPlaceHolder({
  /// Redaction placeholder text that will replace the redacted text in session for the custom text redaction placeholder type.
  final pulumi.Input<String?>? redactionPlaceHolderText,

  /// Redaction placeholder type that will replace the redacted text in session. Currently, only `CustomText` is supported.
  required final pulumi.Input<String> redactionPlaceHolderType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'redactionPlaceHolderText': ?redactionPlaceHolderText,
      'redactionPlaceHolderType': redactionPlaceHolderType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redactionPlaceHolderText: pulumi.decodeOptionalInput(
        map['redactionPlaceHolderText'],
        pulumi.decodeString,
      ),
      redactionPlaceHolderType: pulumi.decodeInput(
        map['redactionPlaceHolderType'],
        pulumi.decodeString,
      ),
    );
  }
}
