// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_education_get_student_args_doc}
/// Arguments for getStudent.
/// {@endtemplate}
/// {@macro pulumi_education_get_student_args_doc}
class const GetStudentArgs({
  /// The name of the billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The name of the billing profile.
  required final pulumi.Input<String> billingProfileName,

  /// The name of the invoice section.
  required final pulumi.Input<String> invoiceSectionName,

  /// The student alias.
  required final pulumi.Input<String> studentAlias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingProfileName': billingProfileName,
      'invoiceSectionName': invoiceSectionName,
      'studentAlias': studentAlias,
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
      invoiceSectionName: pulumi.decodeInput(
        map['invoiceSectionName'],
        pulumi.decodeString,
      ),
      studentAlias: pulumi.decodeInput(
        map['studentAlias'],
        pulumi.decodeString,
      ),
    );
  }
}
