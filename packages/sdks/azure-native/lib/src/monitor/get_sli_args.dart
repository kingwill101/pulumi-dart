// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_sli_args_doc}
/// Arguments for getSli.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_sli_args_doc}
class const GetSliArgs({
  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,

  /// Name of the SLI that is given by the user.
  required final pulumi.Input<String> sliName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceGroupName': serviceGroupName,
      'sliName': sliName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
      sliName: pulumi.decodeInput(map['sliName'], pulumi.decodeString),
    );
  }
}
