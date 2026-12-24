// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'internal_checker_state.dart';

/// An internal checker allows Uptime checks to run on private/internal GCP resources.
class const InternalChecker({
  /// The checker's human-readable name. The display name should be unique within a Cloud Monitoring Metrics Scope in order to make it easier to identify; however, uniqueness is not enforced.
  final pulumi.Input<String?>? displayName,

  /// The GCP zone the Uptime check should egress from. Only respected for internal Uptime checks, where internal_network is specified.
  final pulumi.Input<String?>? gcpZone,

  /// A unique resource name for this InternalChecker. The format is: projects/[PROJECT_ID_OR_NUMBER]/internalCheckers/[INTERNAL_CHECKER_ID] [PROJECT_ID_OR_NUMBER] is the Cloud Monitoring Metrics Scope project for the Uptime check config associated with the internal checker.
  final pulumi.Input<String?>? name,

  /// The GCP VPC network (https://cloud.google.com/vpc/docs/vpc) where the internal resource lives (ex: "default").
  final pulumi.Input<String?>? network,

  /// The GCP project ID where the internal checker lives. Not necessary the same as the Metrics Scope project.
  final pulumi.Input<String?>? peerProjectId,

  /// The current operational state of the internal checker.
  final pulumi.Input<InternalCheckerState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'gcpZone': ?gcpZone,
      'name': ?name,
      'network': ?network,
      'peerProjectId': ?peerProjectId,
      'state':
          ?pulumi.Input.mapOptionalInputValue<InternalCheckerState, String>(
            state,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gcpZone: pulumi.decodeOptionalInput(map['gcpZone'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      peerProjectId: pulumi.decodeOptionalInput(
        map['peerProjectId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        InternalCheckerState.fromValue,
      ),
    );
  }
}
