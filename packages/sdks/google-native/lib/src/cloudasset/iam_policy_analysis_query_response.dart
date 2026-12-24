// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_selector_response.dart';
import 'condition_context_response.dart';
import 'identity_selector_response.dart';
import 'options_response.dart';
import 'resource_selector_response.dart';

/// IAM policy analysis query message.
class const IamPolicyAnalysisQueryResponse({
  /// Optional. Specifies roles or permissions for analysis. This is optional.
  required final pulumi.Input<AccessSelectorResponse> accessSelector,

  /// Optional. The hypothetical context for IAM conditions evaluation.
  required final pulumi.Input<ConditionContextResponse> conditionContext,

  /// Optional. Specifies an identity for analysis.
  required final pulumi.Input<IdentitySelectorResponse> identitySelector,

  /// Optional. The query options.
  required final pulumi.Input<OptionsResponse> options,

  /// Optional. Specifies a resource for analysis.
  required final pulumi.Input<ResourceSelectorResponse> resourceSelector,

  /// The relative name of the root asset. Only resources and IAM policies within the scope will be analyzed. This can only be an organization number (such as "organizations/123"), a folder number (such as "folders/123"), a project ID (such as "projects/my-project-id"), or a project number (such as "projects/12345"). To know how to get organization id, visit [here ](https://cloud.google.com/resource-manager/docs/creating-managing-organization#retrieving_your_organization_id). To know how to get folder or project id, visit [here ](https://cloud.google.com/resource-manager/docs/creating-managing-folders#viewing_or_listing_folders_and_projects).
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessSelector':
          pulumi.Input.mapInputValue<
            AccessSelectorResponse,
            Map<String, dynamic>
          >(accessSelector, (value) => value.toMap()),
      'conditionContext':
          pulumi.Input.mapInputValue<
            ConditionContextResponse,
            Map<String, dynamic>
          >(conditionContext, (value) => value.toMap()),
      'identitySelector':
          pulumi.Input.mapInputValue<
            IdentitySelectorResponse,
            Map<String, dynamic>
          >(identitySelector, (value) => value.toMap()),
      'options':
          pulumi.Input.mapInputValue<OptionsResponse, Map<String, dynamic>>(
            options,
            (value) => value.toMap(),
          ),
      'resourceSelector':
          pulumi.Input.mapInputValue<
            ResourceSelectorResponse,
            Map<String, dynamic>
          >(resourceSelector, (value) => value.toMap()),
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessSelector: pulumi.decodeObjectInput(
        map['accessSelector'],
        AccessSelectorResponse.fromMap,
      ),
      conditionContext: pulumi.decodeObjectInput(
        map['conditionContext'],
        ConditionContextResponse.fromMap,
      ),
      identitySelector: pulumi.decodeObjectInput(
        map['identitySelector'],
        IdentitySelectorResponse.fromMap,
      ),
      options: pulumi.decodeObjectInput(
        map['options'],
        OptionsResponse.fromMap,
      ),
      resourceSelector: pulumi.decodeObjectInput(
        map['resourceSelector'],
        ResourceSelectorResponse.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
