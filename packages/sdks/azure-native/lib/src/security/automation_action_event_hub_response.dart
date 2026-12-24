// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The target Event Hub to which event data will be exported. To learn more about Microsoft Defender for Cloud continuous export capabilities, visit https://aka.ms/ASCExportLearnMore
class const AutomationActionEventHubResponse({
  /// Enum. Indicates the action type.
  /// Expected value is 'EventHub'.
  required final pulumi.Input<String> actionType,

  /// The target Event Hub connection string (it will not be included in any response).
  final pulumi.Input<String?>? connectionString,

  /// The target Event Hub Azure Resource ID.
  final pulumi.Input<String?>? eventHubResourceId,

  /// Indicates whether the trusted service is enabled or not.
  final pulumi.Input<bool?>? isTrustedServiceEnabled,

  /// The target Event Hub SAS policy name.
  required final pulumi.Input<String> sasPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'connectionString': ?connectionString,
      'eventHubResourceId': ?eventHubResourceId,
      'isTrustedServiceEnabled': ?isTrustedServiceEnabled,
      'sasPolicyName': sasPolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      eventHubResourceId: pulumi.decodeOptionalInput(
        map['eventHubResourceId'],
        pulumi.decodeString,
      ),
      isTrustedServiceEnabled: pulumi.decodeOptionalInput(
        map['isTrustedServiceEnabled'],
        pulumi.decodeBool,
      ),
      sasPolicyName: pulumi.decodeInput(
        map['sasPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
