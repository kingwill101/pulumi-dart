// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_cloud_control_detail.dart';

/// Input properties used for looking up and filtering Framework resources.
class const FrameworkState({
  /// The category of the framework.
  final pulumi.Input<List<String>?>? categories,

  /// The details of the cloud controls directly added without any grouping in
  /// the framework.
  /// Structure is documented below.
  final pulumi.Input<List<FrameworkCloudControlDetail>?>? cloudControlDetails,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the framework. The maximum length is 2000 characters.
  final pulumi.Input<String?>? description,

  /// Display name of the framework. The maximum length is 200 characters.
  final pulumi.Input<String?>? displayName,

  /// ID of the framework.
  /// This is not the full name of the framework.
  /// This is the last part of the full name of the framework.
  final pulumi.Input<String?>? frameworkId,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Major revision of the framework incremented in ascending order.
  final pulumi.Input<String?>? majorRevisionId,

  /// Identifier. The name of the framework.
  /// Format:
  /// {parent}/locations/{location}/frameworks/{framework_id}
  final pulumi.Input<String?>? name,

  /// (Optional, Deprecated)
  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  ///
  /// &gt; **Warning:** Use `parent` instead.
  final pulumi.Input<String?>? organization,

  /// The parent resource in which to create the resource.
  /// Must be in one of the following formats:
  /// * `projects/{{project}}`
  /// * `organizations/{{organization}}`
  final pulumi.Input<String?>? parent,

  /// cloud providers supported
  final pulumi.Input<List<String>?>? supportedCloudProviders,

  /// The supported enforcement modes of the framework.
  final pulumi.Input<List<String>?>? supportedEnforcementModes,

  /// target resource types supported by the Framework.
  final pulumi.Input<List<String>?>? supportedTargetResourceTypes,

  /// The type of the framework. The default is TYPE_CUSTOM.
  /// Possible values:
  /// BUILT_IN
  /// CUSTOM
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories': ?categories,
      'cloudControlDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrameworkCloudControlDetail>,
            List<Map<String, dynamic>>
          >(
            cloudControlDetails,
            (value) =>
                pulumi.Input.encodeList<
                  FrameworkCloudControlDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'frameworkId': ?frameworkId,
      'location': ?location,
      'majorRevisionId': ?majorRevisionId,
      'name': ?name,
      'organization': ?organization,
      'parent': ?parent,
      'supportedCloudProviders': ?supportedCloudProviders,
      'supportedEnforcementModes': ?supportedEnforcementModes,
      'supportedTargetResourceTypes': ?supportedTargetResourceTypes,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cloudControlDetails: pulumi.decodeOptionalInput(
        map['cloudControlDetails'],
        (value) =>
            pulumi.decodeObjectList(value, FrameworkCloudControlDetail.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      frameworkId: pulumi.decodeOptionalInput(
        map['frameworkId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      majorRevisionId: pulumi.decodeOptionalInput(
        map['majorRevisionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      supportedCloudProviders: pulumi.decodeOptionalInput(
        map['supportedCloudProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedEnforcementModes: pulumi.decodeOptionalInput(
        map['supportedEnforcementModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedTargetResourceTypes: pulumi.decodeOptionalInput(
        map['supportedTargetResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
