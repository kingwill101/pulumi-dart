// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_logging_configuration_redacted_fields.dart';

class const WebAclLoggingConfiguration({
  /// ARN of Kinesis Firehose Delivery Stream.
  required final pulumi.Input<String> logDestination,

  /// Configuration block containing parts of the request that you want redacted from the logs. See `redactedFields` Block below for details.
  final pulumi.Input<WebAclLoggingConfigurationRedactedFields?>? redactedFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDestination': logDestination,
      'redactedFields':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclLoggingConfigurationRedactedFields,
            Map<String, dynamic>
          >(redactedFields, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDestination: pulumi.decodeInput(
        map['logDestination'],
        pulumi.decodeString,
      ),
      redactedFields: pulumi.decodeOptionalObjectInput(
        map['redactedFields'],
        WebAclLoggingConfigurationRedactedFields.fromMap,
      ),
    );
  }
}
