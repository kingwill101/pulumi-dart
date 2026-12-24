// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkManagerManagementGroupConnection resources.
class const NetworkManagerManagementGroupConnectionState({
  /// The Connection state of the Network Manager Management Group Connection.
  final pulumi.Input<String?>? connectionState,

  /// A description of the Network Manager Management Group Connection.
  final pulumi.Input<String?>? description,

  /// Specifies the ID of the target Management Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managementGroupId,

  /// Specifies the name which should be used for this Network Manager Management Group Connection. Changing this forces a new Network Manager Management Group Connection to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager which the Management Group is connected to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionState': ?connectionState,
      'description': ?description,
      'managementGroupId': ?managementGroupId,
      'name': ?name,
      'networkManagerId': ?networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionState: pulumi.decodeOptionalInput(
        map['connectionState'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeOptionalInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeOptionalInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
