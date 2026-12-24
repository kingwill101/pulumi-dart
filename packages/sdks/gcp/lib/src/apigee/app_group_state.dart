// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_group_attribute.dart';

/// Input properties used for looking up and filtering AppGroup resources.
class const AppGroupState({
  /// Internal identifier that cannot be edited
  final pulumi.Input<String?>? appGroupId,

  /// A list of attributes
  /// Structure is documented below.
  final pulumi.Input<List<AppGroupAttribute>?>? attributes,

  /// Channel identifier identifies the owner maintaining this grouping.
  final pulumi.Input<String?>? channelId,

  /// A reference to the associated storefront/marketplace.
  final pulumi.Input<String?>? channelUri,

  /// Created time as milliseconds since epoch.
  final pulumi.Input<String?>? createdAt,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// App group name displayed in the UI
  final pulumi.Input<String?>? displayName,

  /// Modified time as milliseconds since epoch.
  final pulumi.Input<String?>? lastModifiedAt,

  /// Name of the AppGroup. Characters you can use in the name are restricted to: A-Z0-9._-$ %.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization associated with the Apigee app group,
  /// in the format `organizations/{{org_name}}`.
  final pulumi.Input<String?>? orgId,

  /// App group name displayed in the UI
  final pulumi.Input<String?>? organization,

  /// Valid values are active or inactive. Note that the status of the AppGroup should be updated via UpdateAppGroupRequest by setting the action as active or inactive.
  /// Possible values are: `active`, `inactive`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appGroupId': ?appGroupId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppGroupAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  AppGroupAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'channelId': ?channelId,
      'channelUri': ?channelUri,
      'createdAt': ?createdAt,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'orgId': ?orgId,
      'organization': ?organization,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appGroupId: pulumi.decodeOptionalInput(
        map['appGroupId'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(value, AppGroupAttribute.fromMap),
      ),
      channelId: pulumi.decodeOptionalInput(
        map['channelId'],
        pulumi.decodeString,
      ),
      channelUri: pulumi.decodeOptionalInput(
        map['channelUri'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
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
      lastModifiedAt: pulumi.decodeOptionalInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
