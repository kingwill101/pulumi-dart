// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkManagerAdminRuleCollection resources.
class const NetworkManagerAdminRuleCollectionState({
  /// A description of the Network Manager Admin Rule Collection.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Network Manager Admin Rule Collection. Changing this forces a new Network Manager Admin Rule Collection to be created.
  final pulumi.Input<String?>? name,

  /// A list of Network Group ID which this Network Manager Admin Rule Collection applies to.
  final pulumi.Input<List<String>?>? networkGroupIds,

  /// Specifies the ID of the Network Manager Security Admin Configuration. Changing this forces a new Network Manager Admin Rule Collection to be created.
  final pulumi.Input<String?>? securityAdminConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'networkGroupIds': ?networkGroupIds,
      'securityAdminConfigurationId': ?securityAdminConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkGroupIds: pulumi.decodeOptionalInput(
        map['networkGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityAdminConfigurationId: pulumi.decodeOptionalInput(
        map['securityAdminConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
