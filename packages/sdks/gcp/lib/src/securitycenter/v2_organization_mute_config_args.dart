// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v2_organization_mute_config_v2_organization_mute_config_args_doc}
/// The set of arguments for V2OrganizationMuteConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v2_organization_mute_config_v2_organization_mute_config_args_doc}
class const V2OrganizationMuteConfigArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the mute config.
  final pulumi.Input<String?>? description,

  /// An expression that defines the filter to apply across create/update
  /// events of findings. While creating a filter string, be mindful of
  /// the scope in which the mute configuration is being created. E.g.,
  /// If a filter contains project = X but is created under the
  /// project = Y scope, it might not match any findings.
  required final pulumi.Input<String> filter,

  /// location Id is provided by organization. If not provided, Use global as default.
  final pulumi.Input<String?>? location,

  /// Unique identifier provided by the client within the parent scope.
  required final pulumi.Input<String> muteConfigId,

  /// The organization whose Cloud Security Command Center the Mute
  /// Config lives in.
  required final pulumi.Input<String> organization,

  /// The type of the mute config.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'filter': filter,
      'location': ?location,
      'muteConfigId': muteConfigId,
      'organization': organization,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      muteConfigId: pulumi.decodeInput(
        map['muteConfigId'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
