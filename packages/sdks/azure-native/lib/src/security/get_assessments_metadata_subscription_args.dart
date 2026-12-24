// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_assessments_metadata_subscription_args_doc}
/// Arguments for getAssessmentsMetadataSubscription.
/// {@endtemplate}
/// {@macro pulumi_security_get_assessments_metadata_subscription_args_doc}
class const GetAssessmentsMetadataSubscriptionArgs({
  /// The Assessment Key - Unique key for the assessment type
  required final pulumi.Input<String> assessmentMetadataName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assessmentMetadataName': assessmentMetadataName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentMetadataName: pulumi.decodeInput(
        map['assessmentMetadataName'],
        pulumi.decodeString,
      ),
    );
  }
}
