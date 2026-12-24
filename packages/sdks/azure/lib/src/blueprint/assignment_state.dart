// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_identity.dart';

/// Input properties used for looking up and filtering Assignment resources.
class const AssignmentState({
  /// The name of the blueprint assigned
  final pulumi.Input<String?>? blueprintName,

  /// The Description on the Blueprint
  final pulumi.Input<String?>? description,

  /// The display name of the blueprint
  final pulumi.Input<String?>? displayName,

  /// An `identity` block as defined below.
  final pulumi.Input<AssignmentIdentity?>? identity,

  /// The Azure location of the Assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// a list of up to 200 actions that are permitted to bypass the locks applied by the Blueprint.
  final pulumi.Input<List<String>?>? lockExcludeActions,

  /// a list of up to 5 Principal IDs that are permitted to bypass the locks applied by the Blueprint.
  final pulumi.Input<List<String>?>? lockExcludePrincipals,

  /// The locking mode of the Blueprint Assignment. One of `None` (Default), `AllResourcesReadOnly`, or `AllResourcesDoNotDelete`. Defaults to `None`.
  final pulumi.Input<String?>? lockMode,

  /// The name of the Blueprint Assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// a JSON string to supply Blueprint Assignment parameter values.
  ///
  /// &gt; **NOTE:** Improperly formatted JSON, or missing values required by a Blueprint will cause the assignment to fail.
  final pulumi.Input<String?>? parameterValues,

  /// a JSON string to supply the Blueprint Resource Group information.
  ///
  /// &gt; **NOTE:** Improperly formatted JSON, or missing values required by a Blueprint will cause the assignment to fail.
  final pulumi.Input<String?>? resourceGroups,

  /// The Subscription ID the Blueprint Published Version is to be applied to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetSubscriptionId,
  final pulumi.Input<String?>? type,

  /// The ID of the Published Version of the blueprint to be assigned.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprintName': ?blueprintName,
      'description': ?description,
      'displayName': ?displayName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AssignmentIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'lockExcludeActions': ?lockExcludeActions,
      'lockExcludePrincipals': ?lockExcludePrincipals,
      'lockMode': ?lockMode,
      'name': ?name,
      'parameterValues': ?parameterValues,
      'resourceGroups': ?resourceGroups,
      'targetSubscriptionId': ?targetSubscriptionId,
      'type': ?type,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprintName: pulumi.decodeOptionalInput(
        map['blueprintName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AssignmentIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockExcludeActions: pulumi.decodeOptionalInput(
        map['lockExcludeActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lockExcludePrincipals: pulumi.decodeOptionalInput(
        map['lockExcludePrincipals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lockMode: pulumi.decodeOptionalInput(
        map['lockMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        pulumi.decodeString,
      ),
      resourceGroups: pulumi.decodeOptionalInput(
        map['resourceGroups'],
        pulumi.decodeString,
      ),
      targetSubscriptionId: pulumi.decodeOptionalInput(
        map['targetSubscriptionId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
