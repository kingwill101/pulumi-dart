// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_data_collection_rule_association_args_doc}
/// Arguments for getDataCollectionRuleAssociation.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_data_collection_rule_association_args_doc}
class const GetDataCollectionRuleAssociationArgs({
  /// The name of the association. The name is case insensitive.
  required final pulumi.Input<String> associationName,

  /// The identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationName': associationName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationName: pulumi.decodeInput(
        map['associationName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
