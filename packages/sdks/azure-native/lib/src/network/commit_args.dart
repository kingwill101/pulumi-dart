// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commit_properties.dart';

/// {@template pulumi_network_commit_args_doc}
/// The set of arguments for Commit.
/// {@endtemplate}
/// {@macro pulumi_network_commit_args_doc}
class const CommitArgs({
  /// The name of the commit.
  final pulumi.Input<String?>? commitName,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The Commit properties
  final pulumi.Input<CommitProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitName': ?commitName,
      'networkManagerName': networkManagerName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CommitProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitName: pulumi.decodeOptionalInput(
        map['commitName'],
        pulumi.decodeString,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CommitProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
