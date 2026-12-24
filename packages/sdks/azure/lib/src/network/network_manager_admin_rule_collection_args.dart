// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_admin_rule_collection_network_manager_admin_rule_collection_args_doc}
/// The set of arguments for NetworkManagerAdminRuleCollection.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_admin_rule_collection_network_manager_admin_rule_collection_args_doc}
class const NetworkManagerAdminRuleCollectionArgs({
  /// A description of the Network Manager Admin Rule Collection.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Network Manager Admin Rule Collection. Changing this forces a new Network Manager Admin Rule Collection to be created.
  final pulumi.Input<String?>? name,

  /// A list of Network Group ID which this Network Manager Admin Rule Collection applies to.
  required final pulumi.Input<List<String>> networkGroupIds,

  /// Specifies the ID of the Network Manager Security Admin Configuration. Changing this forces a new Network Manager Admin Rule Collection to be created.
  required final pulumi.Input<String> securityAdminConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'networkGroupIds': networkGroupIds,
      'securityAdminConfigurationId': securityAdminConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkGroupIds: pulumi.decodeInput(
        map['networkGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityAdminConfigurationId: pulumi.decodeInput(
        map['securityAdminConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
