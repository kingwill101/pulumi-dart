// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExperienceConfigurationContentSourceConfiguration({
  /// Identifiers of the data sources you want to use for your Amazon Kendra Experience.
  required final pulumi.Input<List<String>> dataSourceIds,

  /// Whether to use documents you indexed directly using the `BatchPutDocument API`.
  required final pulumi.Input<bool> directPutContent,

  /// Identifier of the FAQs that you want to use for your Amazon Kendra Experience.
  required final pulumi.Input<List<String>> faqIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceIds': dataSourceIds,
      'directPutContent': directPutContent,
      'faqIds': faqIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceIds: pulumi.decodeInput(
        map['dataSourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      directPutContent: pulumi.decodeInput(
        map['directPutContent'],
        pulumi.decodeBool,
      ),
      faqIds: pulumi.decodeInput(
        map['faqIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
