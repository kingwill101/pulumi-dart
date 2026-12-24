// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 processing settings.
class const X12ProcessingSettingsResponse({
  /// The value indicating whether to convert numerical type to implied decimal.
  required final pulumi.Input<bool> convertImpliedDecimal,

  /// The value indicating whether to create empty xml tags for trailing separators.
  required final pulumi.Input<bool> createEmptyXmlTagsForTrailingSeparators,

  /// The value indicating whether to mask security information.
  required final pulumi.Input<bool> maskSecurityInfo,

  /// The value indicating whether to preserve interchange.
  required final pulumi.Input<bool> preserveInterchange,

  /// The value indicating whether to suspend interchange on error.
  required final pulumi.Input<bool> suspendInterchangeOnError,

  /// The value indicating whether to use dot as decimal separator.
  required final pulumi.Input<bool> useDotAsDecimalSeparator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'convertImpliedDecimal': convertImpliedDecimal,
      'createEmptyXmlTagsForTrailingSeparators':
          createEmptyXmlTagsForTrailingSeparators,
      'maskSecurityInfo': maskSecurityInfo,
      'preserveInterchange': preserveInterchange,
      'suspendInterchangeOnError': suspendInterchangeOnError,
      'useDotAsDecimalSeparator': useDotAsDecimalSeparator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      convertImpliedDecimal: pulumi.decodeInput(
        map['convertImpliedDecimal'],
        pulumi.decodeBool,
      ),
      createEmptyXmlTagsForTrailingSeparators: pulumi.decodeInput(
        map['createEmptyXmlTagsForTrailingSeparators'],
        pulumi.decodeBool,
      ),
      maskSecurityInfo: pulumi.decodeInput(
        map['maskSecurityInfo'],
        pulumi.decodeBool,
      ),
      preserveInterchange: pulumi.decodeInput(
        map['preserveInterchange'],
        pulumi.decodeBool,
      ),
      suspendInterchangeOnError: pulumi.decodeInput(
        map['suspendInterchangeOnError'],
        pulumi.decodeBool,
      ),
      useDotAsDecimalSeparator: pulumi.decodeInput(
        map['useDotAsDecimalSeparator'],
        pulumi.decodeBool,
      ),
    );
  }
}
