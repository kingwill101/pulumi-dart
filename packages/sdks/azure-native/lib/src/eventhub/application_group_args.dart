// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'throttling_policy.dart';

/// {@template pulumi_eventhub_application_group_args_doc}
/// The set of arguments for ApplicationGroup.
/// {@endtemplate}
/// {@macro pulumi_eventhub_application_group_args_doc}
class const ApplicationGroupArgs({
  /// The Application Group name
  final pulumi.Input<String?>? applicationGroupName,

  /// The Unique identifier for application group.Supports SAS(SASKeyName=KeyName) or AAD(AADAppID=Guid)
  required final pulumi.Input<String> clientAppGroupIdentifier,

  /// Determines if Application Group is allowed to create connection with namespace or not. Once the isEnabled is set to false, all the existing connections of application group gets dropped and no new connections will be allowed
  final pulumi.Input<bool?>? isEnabled,

  /// The Namespace name
  required final pulumi.Input<String> namespaceName,

  /// List of group policies that define the behavior of application group. The policies can support resource governance scenarios such as limiting ingress or egress traffic.
  final pulumi.Input<List<ThrottlingPolicy>?>? policies,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGroupName': ?applicationGroupName,
      'clientAppGroupIdentifier': clientAppGroupIdentifier,
      'isEnabled': ?isEnabled,
      'namespaceName': namespaceName,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThrottlingPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<ThrottlingPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGroupName: pulumi.decodeOptionalInput(
        map['applicationGroupName'],
        pulumi.decodeString,
      ),
      clientAppGroupIdentifier: pulumi.decodeInput(
        map['clientAppGroupIdentifier'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, ThrottlingPolicy.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
