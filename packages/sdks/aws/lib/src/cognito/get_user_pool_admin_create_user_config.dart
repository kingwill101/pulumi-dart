// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_pool_admin_create_user_config_invite_message_template.dart';

class const GetUserPoolAdminCreateUserConfig({
  /// - Whether only admins can create users.
  required final pulumi.Input<bool> allowAdminCreateUserOnly,
  required final pulumi.Input<
    List<GetUserPoolAdminCreateUserConfigInviteMessageTemplate>
  >
  inviteMessageTemplates,

  /// - Number of days an unconfirmed user account remains valid.
  /// * invite_message_template - Templates for invitation messages.
  required final pulumi.Input<int> unusedAccountValidityDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAdminCreateUserOnly': allowAdminCreateUserOnly,
      'inviteMessageTemplates':
          pulumi.Input.mapInputValue<
            List<GetUserPoolAdminCreateUserConfigInviteMessageTemplate>,
            List<Map<String, dynamic>>
          >(
            inviteMessageTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolAdminCreateUserConfigInviteMessageTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unusedAccountValidityDays': unusedAccountValidityDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAdminCreateUserOnly: pulumi.decodeInput(
        map['allowAdminCreateUserOnly'],
        pulumi.decodeBool,
      ),
      inviteMessageTemplates: pulumi.decodeInput(
        map['inviteMessageTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolAdminCreateUserConfigInviteMessageTemplate.fromMap,
        ),
      ),
      unusedAccountValidityDays: pulumi.decodeInput(
        map['unusedAccountValidityDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
