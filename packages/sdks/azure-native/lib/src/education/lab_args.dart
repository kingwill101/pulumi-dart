// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amount.dart';

/// {@template pulumi_education_lab_args_doc}
/// The set of arguments for Lab.
/// {@endtemplate}
/// {@macro pulumi_education_lab_args_doc}
class const LabArgs({
  /// The name of the billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The name of the billing profile.
  required final pulumi.Input<String> billingProfileName,

  /// Default monetary cap for each student in this lab
  required final pulumi.Input<Amount> budgetPerStudent,

  /// The type of currency being used for the value.
  final pulumi.Input<String?>? currency,

  /// Detail description of this lab
  required final pulumi.Input<String> description,

  /// Lab Display Name
  required final pulumi.Input<String> displayName,

  /// Default expiration date for each student in this lab
  required final pulumi.Input<String> expirationDate,

  /// The name of the invoice section.
  required final pulumi.Input<String> invoiceSectionName,

  /// Amount value.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingProfileName': billingProfileName,
      'budgetPerStudent':
          pulumi.Input.mapInputValue<Amount, Map<String, dynamic>>(
            budgetPerStudent,
            (value) => value.toMap(),
          ),
      'currency': ?currency,
      'description': description,
      'displayName': displayName,
      'expirationDate': expirationDate,
      'invoiceSectionName': invoiceSectionName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      billingProfileName: pulumi.decodeInput(
        map['billingProfileName'],
        pulumi.decodeString,
      ),
      budgetPerStudent: pulumi.decodeObjectInput(
        map['budgetPerStudent'],
        Amount.fromMap,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      invoiceSectionName: pulumi.decodeInput(
        map['invoiceSectionName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
