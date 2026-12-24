// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amount.dart';

/// {@template pulumi_education_student_args_doc}
/// The set of arguments for Student.
/// {@endtemplate}
/// {@macro pulumi_education_student_args_doc}
class const StudentArgs({
  /// The name of the billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The name of the billing profile.
  required final pulumi.Input<String> billingProfileName,

  /// Student Budget
  required final pulumi.Input<Amount> budget,

  /// Student Email
  required final pulumi.Input<String> email,

  /// Date this student is set to expire from the lab.
  required final pulumi.Input<String> expirationDate,

  /// First Name
  required final pulumi.Input<String> firstName,

  /// The name of the invoice section.
  required final pulumi.Input<String> invoiceSectionName,

  /// Last Name
  required final pulumi.Input<String> lastName,

  /// Student Role
  required final pulumi.Input<dynamic> role,

  /// The student alias.
  final pulumi.Input<String?>? studentAlias,

  /// Subscription alias
  final pulumi.Input<String?>? subscriptionAlias,

  /// subscription invite last sent date
  final pulumi.Input<String?>? subscriptionInviteLastSentDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingProfileName': billingProfileName,
      'budget': pulumi.Input.mapInputValue<Amount, Map<String, dynamic>>(
        budget,
        (value) => value.toMap(),
      ),
      'email': email,
      'expirationDate': expirationDate,
      'firstName': firstName,
      'invoiceSectionName': invoiceSectionName,
      'lastName': lastName,
      'role': role,
      'studentAlias': ?studentAlias,
      'subscriptionAlias': ?subscriptionAlias,
      'subscriptionInviteLastSentDate': ?subscriptionInviteLastSentDate,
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
      budget: pulumi.decodeObjectInput(map['budget'], Amount.fromMap),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      invoiceSectionName: pulumi.decodeInput(
        map['invoiceSectionName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], (value) => value),
      studentAlias: pulumi.decodeOptionalInput(
        map['studentAlias'],
        pulumi.decodeString,
      ),
      subscriptionAlias: pulumi.decodeOptionalInput(
        map['subscriptionAlias'],
        pulumi.decodeString,
      ),
      subscriptionInviteLastSentDate: pulumi.decodeOptionalInput(
        map['subscriptionInviteLastSentDate'],
        pulumi.decodeString,
      ),
    );
  }
}
