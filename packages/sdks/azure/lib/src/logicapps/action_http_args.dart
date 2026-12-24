// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_http_run_after.dart';

/// {@template pulumi_logicapps_action_http_action_http_args_doc}
/// The set of arguments for ActionHttp.
/// {@endtemplate}
/// {@macro pulumi_logicapps_action_http_action_http_args_doc}
class const ActionHttpArgs({
  /// Specifies the HTTP Body that should be sent to the `uri` when this HTTP Action is triggered.
  final pulumi.Input<String?>? body,

  /// Specifies a Map of Key-Value Pairs that should be sent to the `uri` when this HTTP Action is triggered.
  final pulumi.Input<Map<String, String>?>? headers,

  /// Specifies the ID of the Logic App Workflow. Changing this forces a new resource to be created.
  required final pulumi.Input<String> logicAppId,

  /// Specifies the HTTP Method which should be used for this HTTP Action. Possible values include `DELETE`, `GET`, `PATCH`, `POST` and `PUT`.
  required final pulumi.Input<String> method,

  /// Specifies the name of the HTTP Action to be created within the Logic App Workflow. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** This name must be unique across all Actions within the Logic App Workflow.
  final pulumi.Input<String?>? name,

  /// Specifies a Map of Key-Value Pairs that should be sent to the `uri` when this HTTP Action is triggered.
  final pulumi.Input<Map<String, String>?>? queries,

  /// Specifies the place of the HTTP Action in the Logic App Workflow. If not specified, the HTTP Action is right after the Trigger. A `runAfter` block is as defined below.
  final pulumi.Input<List<ActionHttpRunAfter>?>? runAfters,

  /// Specifies the URI which will be called when this HTTP Action is triggered.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'headers': ?headers,
      'logicAppId': logicAppId,
      'method': method,
      'name': ?name,
      'queries': ?queries,
      'runAfters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionHttpRunAfter>,
            List<Map<String, dynamic>>
          >(
            runAfters,
            (value) =>
                pulumi.Input.encodeList<
                  ActionHttpRunAfter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      logicAppId: pulumi.decodeInput(map['logicAppId'], pulumi.decodeString),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queries: pulumi.decodeOptionalInput(
        map['queries'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runAfters: pulumi.decodeOptionalInput(
        map['runAfters'],
        (value) => pulumi.decodeObjectList(value, ActionHttpRunAfter.fromMap),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
