// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_identity.dart';

/// {@template pulumi_blueprint_assignment_assignment_args_doc}
/// The set of arguments for Assignment.
/// {@endtemplate}
/// {@macro pulumi_blueprint_assignment_assignment_args_doc}
class const AssignmentArgs({
  /// An `identity` block as defined below.
  required final pulumi.Input<AssignmentIdentity> identity,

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
  required final pulumi.Input<String> targetSubscriptionId,

  /// The ID of the Published Version of the blueprint to be assigned.
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          pulumi.Input.mapInputValue<AssignmentIdentity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'lockExcludeActions': ?lockExcludeActions,
      'lockExcludePrincipals': ?lockExcludePrincipals,
      'lockMode': ?lockMode,
      'name': ?name,
      'parameterValues': ?parameterValues,
      'resourceGroups': ?resourceGroups,
      'targetSubscriptionId': targetSubscriptionId,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeObjectInput(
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
      targetSubscriptionId: pulumi.decodeInput(
        map['targetSubscriptionId'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
