// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iam_policy_analysis_query.dart';

/// The query content.
class const QueryContent({
  /// An IAM Policy Analysis query, which could be used in the AssetService.AnalyzeIamPolicy RPC or the AssetService.AnalyzeIamPolicyLongrunning RPC.
  final pulumi.Input<IamPolicyAnalysisQuery?>? iamPolicyAnalysisQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamPolicyAnalysisQuery':
          ?pulumi.Input.mapOptionalInputValue<
            IamPolicyAnalysisQuery,
            Map<String, dynamic>
          >(iamPolicyAnalysisQuery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamPolicyAnalysisQuery: pulumi.decodeOptionalObjectInput(
        map['iamPolicyAnalysisQuery'],
        IamPolicyAnalysisQuery.fromMap,
      ),
    );
  }
}
