// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_scheduled_entity_mapping_field_mapping.dart';

class const AlertRuleScheduledEntityMapping({
  /// The type of the entity. Possible values are `Account`, `AzureResource`, `CloudApplication`, `DNS`, `File`, `FileHash`, `Host`, `IP`, `Mailbox`, `MailCluster`, `MailMessage`, `Malware`, `Process`, `RegistryKey`, `RegistryValue`, `SecurityGroup`, `SubmissionMail`, `URL`.
  required final pulumi.Input<String> entityType,

  /// A list of `fieldMapping` blocks as defined below.
  required final pulumi.Input<List<AlertRuleScheduledEntityMappingFieldMapping>>
  fieldMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityType': entityType,
      'fieldMappings':
          pulumi.Input.mapInputValue<
            List<AlertRuleScheduledEntityMappingFieldMapping>,
            List<Map<String, dynamic>>
          >(
            fieldMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleScheduledEntityMappingFieldMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      fieldMappings: pulumi.decodeInput(
        map['fieldMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleScheduledEntityMappingFieldMapping.fromMap,
        ),
      ),
    );
  }
}
