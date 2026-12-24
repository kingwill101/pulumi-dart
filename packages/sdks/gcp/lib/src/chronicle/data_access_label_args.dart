// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chronicle_data_access_label_data_access_label_args_doc}
/// The set of arguments for DataAccessLabel.
/// {@endtemplate}
/// {@macro pulumi_chronicle_data_access_label_data_access_label_args_doc}
class const DataAccessLabelArgs({
  /// Required. The ID to use for the data access label, which will become the label's
  /// display name and the final component of the label's resource name. The
  /// maximum number of characters should be 63. Regex pattern is as per AIP:
  /// https://google.aip.dev/122#resource-id-segments
  required final pulumi.Input<String> dataAccessLabelId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. A description of the data access label for a human reader.
  final pulumi.Input<String?>? description,

  /// The unique identifier for the Chronicle instance, which is the same as the customer ID.
  required final pulumi.Input<String> instance,

  /// The location of the resource. This is the geographical region where the Chronicle instance resides, such as "us" or "europe-west2".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A UDM query over event data.
  required final pulumi.Input<String> udmQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAccessLabelId': dataAccessLabelId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'instance': instance,
      'location': location,
      'project': ?project,
      'udmQuery': udmQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAccessLabelId: pulumi.decodeInput(
        map['dataAccessLabelId'],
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
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      udmQuery: pulumi.decodeInput(map['udmQuery'], pulumi.decodeString),
    );
  }
}
