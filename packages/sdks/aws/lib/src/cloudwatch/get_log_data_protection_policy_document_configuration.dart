// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_log_data_protection_policy_document_configuration_custom_data_identifier.dart';

class const GetLogDataProtectionPolicyDocumentConfiguration({
  /// Configures custom regular expressions to detect sensitive data. Read more in [Custom data identifiers](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL-custom-data-identifiers.html).
  final pulumi.Input<
    List<GetLogDataProtectionPolicyDocumentConfigurationCustomDataIdentifier>?
  >?
  customDataIdentifiers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDataIdentifiers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetLogDataProtectionPolicyDocumentConfigurationCustomDataIdentifier
            >,
            List<Map<String, dynamic>>
          >(
            customDataIdentifiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetLogDataProtectionPolicyDocumentConfigurationCustomDataIdentifier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDataIdentifiers: pulumi.decodeOptionalInput(
        map['customDataIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLogDataProtectionPolicyDocumentConfigurationCustomDataIdentifier
              .fromMap,
        ),
      ),
    );
  }
}
