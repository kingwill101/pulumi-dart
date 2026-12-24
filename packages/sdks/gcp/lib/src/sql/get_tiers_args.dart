// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_tiers_get_tiers_args_doc}
/// Arguments for getTiers.
/// {@endtemplate}
/// {@macro pulumi_sql_get_tiers_get_tiers_args_doc}
class const GetTiersArgs({
  /// The Project ID for which to list tiers. If `project` is not provided, the project defined within the default provider configuration is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
