// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pre_release_access_request_spec.dart';

/// {@template pulumi_testbase_action_request_args_doc}
/// The set of arguments for ActionRequest.
/// {@endtemplate}
/// {@macro pulumi_testbase_action_request_args_doc}
class const ActionRequestArgs({
  final pulumi.Input<String?>? actionRequestName,
  final pulumi.Input<PreReleaseAccessRequestSpec?>? preReleaseAccessRequestSpec,
  required final pulumi.Input<dynamic> requestType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionRequestName': ?actionRequestName,
      'preReleaseAccessRequestSpec':
          ?pulumi.Input.mapOptionalInputValue<
            PreReleaseAccessRequestSpec,
            Map<String, dynamic>
          >(preReleaseAccessRequestSpec, (value) => value.toMap()),
      'requestType': requestType,
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionRequestName: pulumi.decodeOptionalInput(
        map['actionRequestName'],
        pulumi.decodeString,
      ),
      preReleaseAccessRequestSpec: pulumi.decodeOptionalObjectInput(
        map['preReleaseAccessRequestSpec'],
        PreReleaseAccessRequestSpec.fromMap,
      ),
      requestType: pulumi.decodeInput(map['requestType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
