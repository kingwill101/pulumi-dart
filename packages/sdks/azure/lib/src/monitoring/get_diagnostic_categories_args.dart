// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_get_diagnostic_categories_get_diagnostic_categories_args_doc}
/// Arguments for getDiagnosticCategories.
/// {@endtemplate}
/// {@macro pulumi_monitoring_get_diagnostic_categories_get_diagnostic_categories_args_doc}
class const GetDiagnosticCategoriesArgs({
  /// The ID of an existing Resource which Monitor Diagnostics Categories should be retrieved for.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceId': resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
