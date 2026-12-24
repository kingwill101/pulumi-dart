// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_data_collector_args_doc}
/// Arguments for getDataCollector.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_data_collector_args_doc}
class const GetDataCollectorArgs({
  required final pulumi.Input<String> datacollectorId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datacollectorId': datacollectorId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datacollectorId: pulumi.decodeInput(
        map['datacollectorId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
