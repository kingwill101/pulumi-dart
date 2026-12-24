// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_project_feature_config_auto_annotate_config.dart';
import 'control_project_feature_config_filter.dart';

/// Input properties used for looking up and filtering ControlProjectFeatureConfig resources.
class const ControlProjectFeatureConfigState({
  /// The configuration for the Auto Annotate feature, which uses AI models to generate
  /// annotations for objects in Cloud Storage buckets.
  /// Structure is documented below.
  final pulumi.Input<ControlProjectFeatureConfigAutoAnnotateConfig?>?
  autoAnnotateConfig,

  /// The time at which the feature configuration was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the feature configuration. The description can be up to 256 characters long.
  final pulumi.Input<String?>? description,

  /// The ID of the feature configuration, which becomes the final component of its resource name.
  /// The ID must be 1 to 63 characters long, start with a lowercase letter, and contain only
  /// lowercase letters, digits, and dashes. The last character can't be a dash.
  final pulumi.Input<String?>? featureConfigId,

  /// A filter that limits the feature configuration to specific Cloud Storage buckets.
  /// Structure is documented below.
  final pulumi.Input<ControlProjectFeatureConfigFilter?>? filter,

  /// The resource name of the feature configuration, in the format
  /// `projects/{project}/locations/global/featureConfigs/{feature_config_id}`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of the feature configuration, for example `AUTO_ANNOTATE`.
  final pulumi.Input<String?>? type,

  /// The time at which the feature configuration was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoAnnotateConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ControlProjectFeatureConfigAutoAnnotateConfig,
            Map<String, dynamic>
          >(autoAnnotateConfig, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'featureConfigId': ?featureConfigId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ControlProjectFeatureConfigFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoAnnotateConfig: pulumi.decodeOptionalObjectInput(
        map['autoAnnotateConfig'],
        ControlProjectFeatureConfigAutoAnnotateConfig.fromMap,
      ),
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
      featureConfigId: pulumi.decodeOptionalInput(
        map['featureConfigId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ControlProjectFeatureConfigFilter.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
