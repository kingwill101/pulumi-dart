// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectOverrideConfigurationDocumentSensitiveDataConfigurationPiiEntitiesConfiguration({
  /// Set of PII entity types to detect, such as `ALL`, `NAME`, `EMAIL` or `US_SOCIAL_SECURITY_NUMBER`. See the [API reference](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_data-automation_PIIEntitiesConfiguration.html) for all valid values.
  final pulumi.Input<List<String>?>? piiEntityTypes,

  /// How to mask redacted data. Valid values: `PII`, `ENTITY_TYPE`.
  final pulumi.Input<String?>? redactionMaskMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'piiEntityTypes': ?piiEntityTypes,
      'redactionMaskMode': ?redactionMaskMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      piiEntityTypes: pulumi.decodeOptionalInput(
        map['piiEntityTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redactionMaskMode: pulumi.decodeOptionalInput(
        map['redactionMaskMode'],
        pulumi.decodeString,
      ),
    );
  }
}
