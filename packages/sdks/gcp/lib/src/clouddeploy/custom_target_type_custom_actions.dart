// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_target_type_custom_actions_include_skaffold_module.dart';

class const CustomTargetTypeCustomActions({
  /// The Skaffold custom action responsible for deploy operations.
  required final pulumi.Input<String> deployAction,

  /// List of Skaffold modules Cloud Deploy will include in the Skaffold Config as required before performing diagnose.
  /// Structure is documented below.
  final pulumi.Input<List<CustomTargetTypeCustomActionsIncludeSkaffoldModule>?>?
  includeSkaffoldModules,

  /// The Skaffold custom action responsible for render operations. If not provided then Cloud Deploy will perform the render operations via `skaffold render`.
  final pulumi.Input<String?>? renderAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployAction': deployAction,
      'includeSkaffoldModules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomTargetTypeCustomActionsIncludeSkaffoldModule>,
            List<Map<String, dynamic>>
          >(
            includeSkaffoldModules,
            (value) =>
                pulumi.Input.encodeList<
                  CustomTargetTypeCustomActionsIncludeSkaffoldModule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'renderAction': ?renderAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployAction: pulumi.decodeInput(
        map['deployAction'],
        pulumi.decodeString,
      ),
      includeSkaffoldModules: pulumi.decodeOptionalInput(
        map['includeSkaffoldModules'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomTargetTypeCustomActionsIncludeSkaffoldModule.fromMap,
        ),
      ),
      renderAction: pulumi.decodeOptionalInput(
        map['renderAction'],
        pulumi.decodeString,
      ),
    );
  }
}
