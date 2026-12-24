// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iam_policy_analysis_query_response.dart';

/// The query content.
class const QueryContentResponse({
  /// An IAM Policy Analysis query, which could be used in the AssetService.AnalyzeIamPolicy RPC or the AssetService.AnalyzeIamPolicyLongrunning RPC.
  required final pulumi.Input<IamPolicyAnalysisQueryResponse>
  iamPolicyAnalysisQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamPolicyAnalysisQuery':
          pulumi.Input.mapInputValue<
            IamPolicyAnalysisQueryResponse,
            Map<String, dynamic>
          >(iamPolicyAnalysisQuery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamPolicyAnalysisQuery: pulumi.decodeObjectInput(
        map['iamPolicyAnalysisQuery'],
        IamPolicyAnalysisQueryResponse.fromMap,
      ),
    );
  }
}
