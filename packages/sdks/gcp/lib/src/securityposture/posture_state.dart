// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set.dart';

/// Input properties used for looking up and filtering Posture resources.
class const PostureState({
  /// Time the Posture was created in UTC.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the posture.
  final pulumi.Input<String?>? description,

  /// For Resource freshness validation (https://google.aip.dev/154)
  final pulumi.Input<String?>? etag,

  /// Location of the resource, eg: global.
  final pulumi.Input<String?>? location,

  /// Name of the posture.
  final pulumi.Input<String?>? name,

  /// The parent of the resource, an organization. Format should be `organizations/{organization_id}`.
  final pulumi.Input<String?>? parent,

  /// List of policy sets for the posture.
  /// Structure is documented below.
  final pulumi.Input<List<PosturePolicySet>?>? policySets,

  /// Id of the posture. It is an immutable field.
  final pulumi.Input<String?>? postureId,

  /// If set, there are currently changes in flight to the posture.
  final pulumi.Input<bool?>? reconciling,

  /// Revision_id of the posture.
  final pulumi.Input<String?>? revisionId,

  /// State of the posture. Update to state field should not be triggered along with
  /// with other field updates.
  /// Possible values are: `DEPRECATED`, `DRAFT`, `ACTIVE`.
  final pulumi.Input<String?>? state,

  /// Time the Posture was updated in UTC.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'etag': ?etag,
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
      'policySets':
          ?pulumi.Input.mapOptionalInputValue<
            List<PosturePolicySet>,
            List<Map<String, dynamic>>
          >(
            policySets,
            (value) =>
                pulumi.Input.encodeList<PosturePolicySet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'postureId': ?postureId,
      'reconciling': ?reconciling,
      'revisionId': ?revisionId,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      policySets: pulumi.decodeOptionalInput(
        map['policySets'],
        (value) => pulumi.decodeObjectList(value, PosturePolicySet.fromMap),
      ),
      postureId: pulumi.decodeOptionalInput(
        map['postureId'],
        pulumi.decodeString,
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
