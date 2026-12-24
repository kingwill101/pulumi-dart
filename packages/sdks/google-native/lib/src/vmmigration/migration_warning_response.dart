// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_response.dart';
import 'localized_message_response.dart';

/// Represents migration resource warning information that can be used with google.rpc.Status message. MigrationWarning is used to present the user with warning information in migration operations.
class const MigrationWarningResponse({
  /// Suggested action for solving the warning.
  required final pulumi.Input<LocalizedMessageResponse> actionItem,

  /// The warning code.
  required final pulumi.Input<String> code,

  /// URL(s) pointing to additional information on handling the current warning.
  required final pulumi.Input<List<LinkResponse>> helpLinks,

  /// The localized warning message.
  required final pulumi.Input<LocalizedMessageResponse> warningMessage,

  /// The time the warning occurred.
  required final pulumi.Input<String> warningTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionItem':
          pulumi.Input.mapInputValue<
            LocalizedMessageResponse,
            Map<String, dynamic>
          >(actionItem, (value) => value.toMap()),
      'code': code,
      'helpLinks':
          pulumi.Input.mapInputValue<
            List<LinkResponse>,
            List<Map<String, dynamic>>
          >(
            helpLinks,
            (value) =>
                pulumi.Input.encodeList<LinkResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'warningMessage':
          pulumi.Input.mapInputValue<
            LocalizedMessageResponse,
            Map<String, dynamic>
          >(warningMessage, (value) => value.toMap()),
      'warningTime': warningTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionItem: pulumi.decodeObjectInput(
        map['actionItem'],
        LocalizedMessageResponse.fromMap,
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      helpLinks: pulumi.decodeInput(
        map['helpLinks'],
        (value) => pulumi.decodeObjectList(value, LinkResponse.fromMap),
      ),
      warningMessage: pulumi.decodeObjectInput(
        map['warningMessage'],
        LocalizedMessageResponse.fromMap,
      ),
      warningTime: pulumi.decodeInput(map['warningTime'], pulumi.decodeString),
    );
  }
}
