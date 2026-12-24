// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_scope_aws_account.dart';
import 'assessment_scope_aws_service.dart';

class const AssessmentScope({
  /// Amazon Web Services accounts that are in scope for the assessment. See `awsAccounts` below.
  final pulumi.Input<List<AssessmentScopeAwsAccount>?>? awsAccounts,

  /// Amazon Web Services services that are included in the scope of the assessment. See `awsServices` below.
  final pulumi.Input<List<AssessmentScopeAwsService>?>? awsServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssessmentScopeAwsAccount>,
            List<Map<String, dynamic>>
          >(
            awsAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  AssessmentScopeAwsAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'awsServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssessmentScopeAwsService>,
            List<Map<String, dynamic>>
          >(
            awsServices,
            (value) =>
                pulumi.Input.encodeList<
                  AssessmentScopeAwsService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccounts: pulumi.decodeOptionalInput(
        map['awsAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, AssessmentScopeAwsAccount.fromMap),
      ),
      awsServices: pulumi.decodeOptionalInput(
        map['awsServices'],
        (value) =>
            pulumi.decodeObjectList(value, AssessmentScopeAwsService.fromMap),
      ),
    );
  }
}
