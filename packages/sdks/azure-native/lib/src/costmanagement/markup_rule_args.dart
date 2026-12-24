// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_metadata.dart';

/// {@template pulumi_costmanagement_markup_rule_args_doc}
/// The set of arguments for MarkupRule.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_markup_rule_args_doc}
class const MarkupRuleArgs({
  /// BillingAccount ID
  required final pulumi.Input<String> billingAccountId,

  /// BillingProfile ID
  required final pulumi.Input<String> billingProfileId,

  /// Customer information for the markup rule.
  required final pulumi.Input<CustomerMetadata> customerDetails,

  /// The description of the markup rule.
  final pulumi.Input<String?>? description,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final pulumi.Input<String?>? eTag,

  /// Ending date of the markup rule.
  final pulumi.Input<String?>? endDate,

  /// Markup rule name.
  final pulumi.Input<String?>? name,

  /// The markup percentage of the rule.
  required final pulumi.Input<double> percentage,

  /// Starting date of the markup rule.
  required final pulumi.Input<String> startDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'billingProfileId': billingProfileId,
      'customerDetails':
          pulumi.Input.mapInputValue<CustomerMetadata, Map<String, dynamic>>(
            customerDetails,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'eTag': ?eTag,
      'endDate': ?endDate,
      'name': ?name,
      'percentage': percentage,
      'startDate': startDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      billingProfileId: pulumi.decodeInput(
        map['billingProfileId'],
        pulumi.decodeString,
      ),
      customerDetails: pulumi.decodeObjectInput(
        map['customerDetails'],
        CustomerMetadata.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeNumber),
      startDate: pulumi.decodeInput(map['startDate'], pulumi.decodeString),
    );
  }
}
