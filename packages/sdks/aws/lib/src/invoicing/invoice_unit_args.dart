// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invoice_unit_rule.dart';
import 'invoice_unit_timeouts.dart';

/// {@template pulumi_invoicing_invoice_unit_invoice_unit_args_doc}
/// The set of arguments for InvoiceUnit.
/// {@endtemplate}
/// {@macro pulumi_invoicing_invoice_unit_invoice_unit_args_doc}
class const InvoiceUnitArgs({
  /// Description of the invoice unit.
  final pulumi.Input<String?>? description,

  /// AWS account ID that receives invoices for this unit. Cannot be changed after creation.
  required final pulumi.Input<String> invoiceReceiver,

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

  /// Whether tax inheritance is disabled for this invoice unit.
  final pulumi.Input<bool?>? taxInheritanceDisabled,
  final pulumi.Input<InvoiceUnitTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'invoiceReceiver': invoiceReceiver,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      invoiceReceiver: pulumi.decodeInput(
        map['invoiceReceiver'],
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
