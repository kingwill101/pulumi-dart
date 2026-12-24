// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeEnvironmentComputeResourcesLaunchTemplate({
  /// ID of the launch template. You must specify either the launch template ID or launch template name in the request, but not both.
  final pulumi.Input<String?>? launchTemplateId,

  /// Name of the launch template.
  final pulumi.Input<String?>? launchTemplateName,

  /// Version number of the launch template. Default: The default version of the launch template.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchTemplateId': ?launchTemplateId,
      'launchTemplateName': ?launchTemplateName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchTemplateId: pulumi.decodeOptionalInput(
        map['launchTemplateId'],
        pulumi.decodeString,
      ),
      launchTemplateName: pulumi.decodeOptionalInput(
        map['launchTemplateName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
