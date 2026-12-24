// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_cloud_connector_args_doc}
/// The set of arguments for CloudConnector.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_cloud_connector_args_doc}
class const CloudConnectorArgs({
  /// Connector billing model
  final pulumi.Input<dynamic>? billingModel,

  /// Connector Name.
  final pulumi.Input<String?>? connectorName,

  /// Credentials authentication key (eg AWS ARN)
  final pulumi.Input<String?>? credentialsKey,

  /// Credentials secret (eg AWS ExternalId)
  final pulumi.Input<String?>? credentialsSecret,

  /// Default ManagementGroupId
  final pulumi.Input<String?>? defaultManagementGroupId,

  /// Connector DisplayName
  final pulumi.Input<String?>? displayName,

  /// Connector kind (eg aws)
  final pulumi.Input<String?>? kind,

  /// Identifying source report. (For AWS this is a CUR report name, defined with Daily and with Resources)
  final pulumi.Input<String?>? reportId,

  /// Billing SubscriptionId
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingModel': ?billingModel,
      'connectorName': ?connectorName,
      'credentialsKey': ?credentialsKey,
      'credentialsSecret': ?credentialsSecret,
      'defaultManagementGroupId': ?defaultManagementGroupId,
      'displayName': ?displayName,
      'kind': ?kind,
      'reportId': ?reportId,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingModel: pulumi.decodeOptionalInput(
        map['billingModel'],
        (value) => value,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      credentialsKey: pulumi.decodeOptionalInput(
        map['credentialsKey'],
        pulumi.decodeString,
      ),
      credentialsSecret: pulumi.decodeOptionalInput(
        map['credentialsSecret'],
        pulumi.decodeString,
      ),
      defaultManagementGroupId: pulumi.decodeOptionalInput(
        map['defaultManagementGroupId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      reportId: pulumi.decodeOptionalInput(
        map['reportId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
