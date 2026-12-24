// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azureresiliencemanagement_get_drill_args_doc}
/// Arguments for getDrill.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_get_drill_args_doc}
class const GetDrillArgs({
  /// The name of the Drill
  required final pulumi.Input<String> drillName,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drillName': drillName,
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drillName: pulumi.decodeInput(map['drillName'], pulumi.decodeString),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
