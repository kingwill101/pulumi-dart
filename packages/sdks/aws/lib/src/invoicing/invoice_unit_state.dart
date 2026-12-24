// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invoice_unit_rule.dart';
import 'invoice_unit_timeouts.dart';

/// Input properties used for looking up and filtering InvoiceUnit resources.
class const InvoiceUnitState({
  /// ARN of the invoice unit.
  final pulumi.Input<String?>? arn,

  /// Description of the invoice unit.
  final pulumi.Input<String?>? description,

  /// AWS account ID that receives invoices for this unit. Cannot be changed after creation.
  final pulumi.Input<String?>? invoiceReceiver,

  /// Timestamp when the invoice unit was last modified.
  final pulumi.Input<String?>? lastModified,

  /// Unique name of the invoice unit. Cannot be changed after creation.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for invoice unit rules. See `rule` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<InvoiceUnitRule>?>? rules,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether tax inheritance is disabled for this invoice unit.
  final pulumi.Input<bool?>? taxInheritanceDisabled,
  final pulumi.Input<InvoiceUnitTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'invoiceReceiver': ?invoiceReceiver,
      'lastModified': ?lastModified,
      'name': ?name,
      'region': ?region,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InvoiceUnitRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<InvoiceUnitRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'taxInheritanceDisabled': ?taxInheritanceDisabled,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InvoiceUnitTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      invoiceReceiver: pulumi.decodeOptionalInput(
        map['invoiceReceiver'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, InvoiceUnitRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taxInheritanceDisabled: pulumi.decodeOptionalInput(
        map['taxInheritanceDisabled'],
        pulumi.decodeBool,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InvoiceUnitTimeouts.fromMap,
      ),
    );
  }
}
