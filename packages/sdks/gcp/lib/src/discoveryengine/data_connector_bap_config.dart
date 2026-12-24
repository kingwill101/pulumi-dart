// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataConnectorBapConfig({
  /// The list of enabled actions for this connector. Supported
  /// values include: `createIssue`, `updateIssue`,
  /// `changeIssueStatus`, `createComment`, `updateComment`,
  /// `uploadAttachment`.
  final pulumi.Input<List<String>?>? enabledActions,

  /// The connector modes supported by the BAP configuration.
  /// The possible values include: `ACTIONS`.
  final pulumi.Input<List<String>?>? supportedConnectorModes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledActions': ?enabledActions,
      'supportedConnectorModes': ?supportedConnectorModes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledActions: pulumi.decodeOptionalInput(
        map['enabledActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedConnectorModes: pulumi.decodeOptionalInput(
        map['supportedConnectorModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
