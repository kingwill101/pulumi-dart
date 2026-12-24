// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TriggerHttpRequest resources.
class const TriggerHttpRequestState({
  /// The URL of the Trigger within the Logic App Workflow. For use with certain resources like monitorActionGroup and security_center_automation.
  final pulumi.Input<String?>? callbackUrl,

  /// Specifies the ID of the Logic App Workflow. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? logicAppId,

  /// Specifies the HTTP Method which the request be using. Possible values include `DELETE`, `GET`, `PATCH`, `POST` or `PUT`.
  final pulumi.Input<String?>? method,

  /// Specifies the name of the HTTP Request Trigger to be created within the Logic App Workflow. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This name must be unique across all Triggers within the Logic App Workflow.
  final pulumi.Input<String?>? name,

  /// Specifies the Relative Path used for this Request.
  ///
  /// &gt; **NOTE:** When `relativePath` is set a `method` must also be set.
  final pulumi.Input<String?>? relativePath,

  /// A JSON Blob defining the Schema of the incoming request. This needs to be valid JSON.
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callbackUrl': ?callbackUrl,
      'logicAppId': ?logicAppId,
      'method': ?method,
      'name': ?name,
      'relativePath': ?relativePath,
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callbackUrl: pulumi.decodeOptionalInput(
        map['callbackUrl'],
        pulumi.decodeString,
      ),
      logicAppId: pulumi.decodeOptionalInput(
        map['logicAppId'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
