// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_data_collection_rule_association_args_doc}
/// The set of arguments for DataCollectionRuleAssociation.
/// {@endtemplate}
/// {@macro pulumi_monitor_data_collection_rule_association_args_doc}
class const DataCollectionRuleAssociationArgs({
  /// The name of the association. The name is case insensitive.
  final pulumi.Input<String?>? associationName,

  /// The resource ID of the data collection endpoint that is to be associated.
  final pulumi.Input<String?>? dataCollectionEndpointId,

  /// The resource ID of the data collection rule that is to be associated.
  final pulumi.Input<String?>? dataCollectionRuleId,

  /// Description of the association.
  final pulumi.Input<String?>? description,

  /// The identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationName': ?associationName,
      'dataCollectionEndpointId': ?dataCollectionEndpointId,
      'dataCollectionRuleId': ?dataCollectionRuleId,
      'description': ?description,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationName: pulumi.decodeOptionalInput(
        map['associationName'],
        pulumi.decodeString,
      ),
      dataCollectionEndpointId: pulumi.decodeOptionalInput(
        map['dataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      dataCollectionRuleId: pulumi.decodeOptionalInput(
        map['dataCollectionRuleId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
