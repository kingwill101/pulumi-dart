// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGroupAzureFunctionReceiver({
  /// The Azure resource ID of the function app.
  required final pulumi.Input<String> functionAppResourceId,

  /// The function name in the function app.
  required final pulumi.Input<String> functionName,

  /// The HTTP trigger url where HTTP request sent to.
  required final pulumi.Input<String> httpTriggerUrl,

  /// Specifies the name of the Action Group.
  required final pulumi.Input<String> name,

  /// Indicates whether to use common alert schema.
  required final pulumi.Input<bool> useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionAppResourceId': functionAppResourceId,
      'functionName': functionName,
      'httpTriggerUrl': httpTriggerUrl,
      'name': name,
      'useCommonAlertSchema': useCommonAlertSchema,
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
      useCommonAlertSchema: pulumi.decodeInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
