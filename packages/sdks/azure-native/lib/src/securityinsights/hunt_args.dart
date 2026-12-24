// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hunt_owner.dart';

/// {@template pulumi_securityinsights_hunt_args_doc}
/// The set of arguments for Hunt.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_hunt_args_doc}
class HuntArgs {
  /// A list of mitre attack tactics the hunt is associated with
  final pulumi.Input<List<dynamic>?>? attackTactics;

  /// A list of a mitre attack techniques the hunt is associated with
  final pulumi.Input<List<String>?>? attackTechniques;

  /// The description of the hunt
  final pulumi.Input<String> description;

  /// The display name of the hunt
  final pulumi.Input<String> displayName;

  /// The hunt id (GUID)
  final pulumi.Input<String?>? huntId;

  /// The hypothesis status of the hunt.
  final pulumi.Input<dynamic>? hypothesisStatus;

  /// List of labels relevant to this hunt
  final pulumi.Input<List<String>?>? labels;

  /// Describes a user that the hunt is assigned to
  final pulumi.Input<HuntOwner?>? owner;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The status of the hunt.
  final pulumi.Input<dynamic>? status;

  /// The name of the workspace.
  final pulumi.Input<String> workspaceName;

  /// Creates a new [HuntArgs].
  /// [attackTactics] A list of mitre attack tactics the hunt is associated with
  /// [attackTechniques] A list of a mitre attack techniques the hunt is associated with
  /// [description] The description of the hunt
  /// [displayName] The display name of the hunt
  /// [huntId] The hunt id (GUID)
  /// [hypothesisStatus] The hypothesis status of the hunt.
  /// [labels] List of labels relevant to this hunt
  /// [owner] Describes a user that the hunt is assigned to
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [status] The status of the hunt.
  /// [workspaceName] The name of the workspace.
  new({
    this.attackTactics,
    this.attackTechniques,
    required this.description,
    required this.displayName,
    this.huntId,
    pulumi.Input<dynamic>? hypothesisStatus,
    this.labels,
    this.owner,
    required this.resourceGroupName,
    pulumi.Input<dynamic>? status,
    required this.workspaceName,
  }) : hypothesisStatus = hypothesisStatus ?? pulumi.Input.fromValue('Unknown'),
       status = status ?? pulumi.Input.fromValue('New');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackTactics': ?attackTactics,
      'attackTechniques': ?attackTechniques,
      'description': description,
      'displayName': displayName,
      'huntId': ?huntId,
      'hypothesisStatus': ?hypothesisStatus,
      'labels': ?labels,
      'owner':
          ?pulumi.Input.mapOptionalInputValue<HuntOwner, Map<String, dynamic>>(
            owner,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'status': ?status,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackTactics: pulumi.decodeOptionalInput(
        map['attackTactics'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      attackTechniques: pulumi.decodeOptionalInput(
        map['attackTechniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      huntId: pulumi.decodeOptionalInput(map['huntId'], pulumi.decodeString),
      hypothesisStatus: pulumi.decodeOptionalInput(
        map['hypothesisStatus'],
        (value) => value,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      owner: pulumi.decodeOptionalObjectInput(map['owner'], HuntOwner.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
