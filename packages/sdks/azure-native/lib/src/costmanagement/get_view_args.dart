// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_view_args_doc}
/// Arguments for getView.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_view_args_doc}
class const GetViewArgs({
  /// View name
  required final pulumi.Input<String> viewName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'viewName': viewName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      viewName: pulumi.decodeInput(map['viewName'], pulumi.decodeString),
    );
  }
}
