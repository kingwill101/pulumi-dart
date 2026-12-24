// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_response_vmmigration_v1alpha1.dart';
import 'localized_message_response_vmmigration_v1alpha1.dart';

/// Represents migration resource warning information that can be used with google.rpc.Status message. MigrationWarning is used to present the user with warning information in migration operations.
class const MigrationWarningResponseVmmigrationV1alpha1({
  /// Suggested action for solving the warning.
  required final pulumi.Input<LocalizedMessageResponseVmmigrationV1alpha1>
  actionItem,

  /// The warning code.
  required final pulumi.Input<String> code,

  /// URL(s) pointing to additional information on handling the current warning.
  required final pulumi.Input<List<LinkResponseVmmigrationV1alpha1>> helpLinks,

  /// The localized warning message.
  required final pulumi.Input<LocalizedMessageResponseVmmigrationV1alpha1>
  warningMessage,

  /// The time the warning occurred.
  required final pulumi.Input<String> warningTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionItem':
          pulumi.Input.mapInputValue<
            LocalizedMessageResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(actionItem, (value) => value.toMap()),
      'code': code,
      'helpLinks':
          pulumi.Input.mapInputValue<
            List<LinkResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            helpLinks,
            (value) =>
                pulumi.Input.encodeList<
                  LinkResponseVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'warningMessage':
          pulumi.Input.mapInputValue<
            LocalizedMessageResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(warningMessage, (value) => value.toMap()),
      'warningTime': warningTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionItem: pulumi.decodeObjectInput(
        map['actionItem'],
        LocalizedMessageResponseVmmigrationV1alpha1.fromMap,
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      helpLinks: pulumi.decodeInput(
        map['helpLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      warningMessage: pulumi.decodeObjectInput(
        map['warningMessage'],
        LocalizedMessageResponseVmmigrationV1alpha1.fromMap,
      ),
      warningTime: pulumi.decodeInput(map['warningTime'], pulumi.decodeString),
    );
  }
}
