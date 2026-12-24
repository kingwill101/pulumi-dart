// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_get_log_view_get_log_view_args_doc}
/// Arguments for getLogView.
/// {@endtemplate}
/// {@macro pulumi_logging_get_log_view_get_log_view_args_doc}
class const GetLogViewArgs({
  /// The bucket of the resource.
  required final pulumi.Input<String> bucket,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The resource name of the view.
  required final pulumi.Input<String> name,

  /// The parent of the resource.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'location': location,
      'name': name,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
