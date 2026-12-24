// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_target_type_custom_actions_include_skaffold_module_git.dart';
import 'custom_target_type_custom_actions_include_skaffold_module_google_cloud_build_repo.dart';
import 'custom_target_type_custom_actions_include_skaffold_module_google_cloud_storage.dart';

class const CustomTargetTypeCustomActionsIncludeSkaffoldModule({
  /// The Skaffold Config modules to use from the specified source.
  final pulumi.Input<List<String>?>? configs,

  /// Remote git repository containing the Skaffold Config modules.
  /// Structure is documented below.
  final pulumi.Input<CustomTargetTypeCustomActionsIncludeSkaffoldModuleGit?>?
  git,

  /// Cloud Build 2nd gen repository containing the Skaffold Config modules.
  /// Structure is documented below.
  final pulumi.Input<
    CustomTargetTypeCustomActionsIncludeSkaffoldModuleGoogleCloudBuildRepo?
  >?
  googleCloudBuildRepo,

  /// Cloud Storage bucket containing Skaffold Config modules.
  /// Structure is documented below.
  final pulumi.Input<
    CustomTargetTypeCustomActionsIncludeSkaffoldModuleGoogleCloudStorage?
  >?
  googleCloudStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs': ?configs,
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            CustomTargetTypeCustomActionsIncludeSkaffoldModuleGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'googleCloudBuildRepo':
          ?pulumi.Input.mapOptionalInputValue<
            CustomTargetTypeCustomActionsIncludeSkaffoldModuleGoogleCloudBuildRepo,
            Map<String, dynamic>
          >(googleCloudBuildRepo, (value) => value.toMap()),
      'googleCloudStorage':
          ?pulumi.Input.mapOptionalInputValue<
            CustomTargetTypeCustomActionsIncludeSkaffoldModuleGoogleCloudStorage,
            Map<String, dynamic>
          >(googleCloudStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeOptionalInput(
        map['configs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        CustomTargetTypeCustomActionsIncludeSkaffoldModuleGit.fromMap,
      ),
      googleCloudBuildRepo: pulumi.decodeOptionalObjectInput(
        map['googleCloudBuildRepo'],
        CustomTargetTypeCustomActionsIncludeSkaffoldModuleGoogleCloudBuildRepo
            .fromMap,
      ),
      googleCloudStorage: pulumi.decodeOptionalObjectInput(
        map['googleCloudStorage'],
        CustomTargetTypeCustomActionsIncludeSkaffoldModuleGoogleCloudStorage
            .fromMap,
      ),
    );
  }
}
