// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_data_collector_data_collector_args_doc}
/// The set of arguments for DataCollector.
/// {@endtemplate}
/// {@macro pulumi_apigee_data_collector_data_collector_args_doc}
class const DataCollectorArgs({
  /// The ID for the data collector. Must begin with `dc_`.
  required final pulumi.Input<String> dataCollectorId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the data collector.
  final pulumi.Input<String?>? description,

  /// The Apigee Organization associated with the Apigee data collector,
  /// in the format `organizations/{{org_name}}`.
  required final pulumi.Input<String> orgId,

  /// The type of data this data collector will collect.
  /// Possible values are: `BOOLEAN`, `DATETIME`, `FLOAT`, `INTEGER`, `STRING`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectorId': dataCollectorId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'orgId': orgId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectorId: pulumi.decodeInput(
        map['dataCollectorId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
