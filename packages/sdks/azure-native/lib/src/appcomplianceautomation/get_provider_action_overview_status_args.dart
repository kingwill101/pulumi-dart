// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_get_provider_action_overview_status_args_doc}
/// Arguments for getProviderActionOverviewStatus.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_get_provider_action_overview_status_args_doc}
class const GetProviderActionOverviewStatusArgs({
  /// The resource type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
