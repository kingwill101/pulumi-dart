// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hook_push_option.dart';

/// Input properties used for looking up and filtering Hook resources.
class const HookState({
  /// Create timestamp.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Determines if the hook disabled or not.
  /// Set to true to stop sending traffic.
  final pulumi.Input<bool?>? disabled,

  /// The events that trigger hook on.
  /// Each value may be one of: `PUSH`, `PULL_REQUEST`, `PULL_REQUEST_COMMENT`.
  final pulumi.Input<List<String>?>? events,

  /// The ID for the Hook.
  final pulumi.Input<String?>? hookId,

  /// The location for the Repository.
  final pulumi.Input<String?>? location,

  /// A unique identifier for a Hook. The name should be of the format:
  /// `projects/{project}/locations/{location_id}/repositories/{repository_id}/hooks/{hook_id}`
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The trigger option for push events.
  /// Structure is documented below.
  final pulumi.Input<HookPushOption?>? pushOption,

  /// The ID for the Repository.
  final pulumi.Input<String?>? repositoryId,

  /// The sensitive query string to be appended to the target URI.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? sensitiveQueryString,

  /// Determines if the hook uses the Repository Service Account to
  /// generate an OIDC ID Token for webhook authentication.
  final pulumi.Input<bool?>? serviceAccountAuth,

  /// The target URI to which the payloads will be delivered.
  final pulumi.Input<String?>? targetUri,

  /// Unique identifier of the hook.
  final pulumi.Input<String?>? uid,

  /// Update timestamp.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'events': ?events,
      'hookId': ?hookId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pushOption':
          ?pulumi.Input.mapOptionalInputValue<
            HookPushOption,
            Map<String, dynamic>
          >(pushOption, (value) => value.toMap()),
      'repositoryId': ?repositoryId,
      'sensitiveQueryString': ?sensitiveQueryString,
      'serviceAccountAuth': ?serviceAccountAuth,
      'targetUri': ?targetUri,
      'uid': ?uid,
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
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hookId: pulumi.decodeOptionalInput(map['hookId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pushOption: pulumi.decodeOptionalObjectInput(
        map['pushOption'],
        HookPushOption.fromMap,
      ),
      repositoryId: pulumi.decodeOptionalInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      sensitiveQueryString: pulumi.decodeOptionalInput(
        map['sensitiveQueryString'],
        pulumi.decodeString,
      ),
      serviceAccountAuth: pulumi.decodeOptionalInput(
        map['serviceAccountAuth'],
        pulumi.decodeBool,
      ),
      targetUri: pulumi.decodeOptionalInput(
        map['targetUri'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
