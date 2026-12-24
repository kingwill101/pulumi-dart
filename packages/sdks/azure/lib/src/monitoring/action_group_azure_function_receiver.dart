// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGroupAzureFunctionReceiver({
  /// The Azure resource ID of the function app.
  required final pulumi.Input<String> functionAppResourceId,

  /// The function name in the function app.
  required final pulumi.Input<String> functionName,

  /// The HTTP trigger url where HTTP request sent to.
  required final pulumi.Input<String> httpTriggerUrl,

  /// The name of the Azure Function receiver.
  required final pulumi.Input<String> name,

  /// Enables or disables the common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionAppResourceId': functionAppResourceId,
      'functionName': functionName,
      'httpTriggerUrl': httpTriggerUrl,
      'name': name,
      'useCommonAlertSchema': ?useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionAppResourceId: pulumi.decodeInput(
        map['functionAppResourceId'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      httpTriggerUrl: pulumi.decodeInput(
        map['httpTriggerUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeOptionalInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
