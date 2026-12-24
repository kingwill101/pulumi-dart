// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_boost_action.dart';
import 'control_condition.dart';
import 'control_filter_action.dart';
import 'control_promote_action.dart';
import 'control_redirect_action.dart';
import 'control_synonyms_action.dart';

/// Input properties used for looking up and filtering Control resources.
class const ControlState({
  /// Changes the returned order of results.
  /// Structure is documented below.
  final pulumi.Input<ControlBoostAction?>? boostAction,

  /// The collection ID. Currently only accepts "defaultCollection".
  final pulumi.Input<String?>? collectionId,

  /// The conditions under which the control is active.
  /// Structure is documented below.
  final pulumi.Input<List<ControlCondition>?>? conditions,

  /// The unique id of the control.
  final pulumi.Input<String?>? controlId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the control. This field must be a UTF-8 encoded
  /// string with a length limit of 128 characters.
  final pulumi.Input<String?>? displayName,

  /// The engine to add the control to.
  final pulumi.Input<String?>? engineId,

  /// Removes entries from returned results.
  /// Structure is documented below.
  final pulumi.Input<ControlFilterAction?>? filterAction,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  final pulumi.Input<String?>? location,

  /// The unique full resource name of the control. Values are of the format
  /// `projects/{project}/locations/{location}/collections/{collection_id}/engines/{engine_id}/controls/{control_id}`.
  /// This field must be a UTF-8 encoded string with a length limit of 1024
  /// characters.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Promotes a specified link for a query.
  /// Structure is documented below.
  final pulumi.Input<ControlPromoteAction?>? promoteAction,

  /// Redirects to a specified URI.
  /// Structure is documented below.
  final pulumi.Input<ControlRedirectAction?>? redirectAction,

  /// The solution type that the control belongs to.
  /// Possible values are: `SOLUTION_TYPE_RECOMMENDATION`, `SOLUTION_TYPE_SEARCH`, `SOLUTION_TYPE_CHAT`, `SOLUTION_TYPE_GENERATIVE_CHAT`.
  final pulumi.Input<String?>? solutionType,

  /// Associates queries with each other.
  /// Structure is documented below.
  final pulumi.Input<ControlSynonymsAction?>? synonymsAction,

  /// The use cases that the control is used for.
  /// Each value may be one of: `SEARCH_USE_CASE_SEARCH`, `SEARCH_USE_CASE_BROWSE`.
  final pulumi.Input<List<String>?>? useCases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostAction':
          ?pulumi.Input.mapOptionalInputValue<
            ControlBoostAction,
            Map<String, dynamic>
          >(boostAction, (value) => value.toMap()),
      'collectionId': ?collectionId,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ControlCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<ControlCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'controlId': ?controlId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'engineId': ?engineId,
      'filterAction':
          ?pulumi.Input.mapOptionalInputValue<
            ControlFilterAction,
            Map<String, dynamic>
          >(filterAction, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'promoteAction':
          ?pulumi.Input.mapOptionalInputValue<
            ControlPromoteAction,
            Map<String, dynamic>
          >(promoteAction, (value) => value.toMap()),
      'redirectAction':
          ?pulumi.Input.mapOptionalInputValue<
            ControlRedirectAction,
            Map<String, dynamic>
          >(redirectAction, (value) => value.toMap()),
      'solutionType': ?solutionType,
      'synonymsAction':
          ?pulumi.Input.mapOptionalInputValue<
            ControlSynonymsAction,
            Map<String, dynamic>
          >(synonymsAction, (value) => value.toMap()),
      'useCases': ?useCases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostAction: pulumi.decodeOptionalObjectInput(
        map['boostAction'],
        ControlBoostAction.fromMap,
      ),
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, ControlCondition.fromMap),
      ),
      controlId: pulumi.decodeOptionalInput(
        map['controlId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      engineId: pulumi.decodeOptionalInput(
        map['engineId'],
        pulumi.decodeString,
      ),
      filterAction: pulumi.decodeOptionalObjectInput(
        map['filterAction'],
        ControlFilterAction.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      promoteAction: pulumi.decodeOptionalObjectInput(
        map['promoteAction'],
        ControlPromoteAction.fromMap,
      ),
      redirectAction: pulumi.decodeOptionalObjectInput(
        map['redirectAction'],
        ControlRedirectAction.fromMap,
      ),
      solutionType: pulumi.decodeOptionalInput(
        map['solutionType'],
        pulumi.decodeString,
      ),
      synonymsAction: pulumi.decodeOptionalObjectInput(
        map['synonymsAction'],
        ControlSynonymsAction.fromMap,
      ),
      useCases: pulumi.decodeOptionalInput(
        map['useCases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
