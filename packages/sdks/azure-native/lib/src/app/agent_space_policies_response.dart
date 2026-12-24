// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geneva_actions_policy_response.dart';

/// Policy configurations for an Agent Space
class const AgentSpacePoliciesResponse({
  /// Configuration for Geneva Actions policy
  final pulumi.Input<GenevaActionsPolicyResponse?>? genevaActionsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'genevaActionsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GenevaActionsPolicyResponse,
            Map<String, dynamic>
          >(genevaActionsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      genevaActionsConfiguration: pulumi.decodeOptionalObjectInput(
        map['genevaActionsConfiguration'],
        GenevaActionsPolicyResponse.fromMap,
      ),
    );
  }
}
