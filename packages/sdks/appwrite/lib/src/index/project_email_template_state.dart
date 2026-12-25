import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProjectEmailTemplate resources.
class const ProjectEmailTemplateState({
  /// The locale the template is for, such as en or pt-br. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? locale,

  /// The email's body, as plain text or HTML. Appwrite fills in placeholders such as {{user}}, {{project}} and {{redirect}} when it sends the email.
  final pulumi.Input<String?>? message,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The email address replies go to, overriding the SMTP configuration's reply_to_email.
  final pulumi.Input<String?>? replyToEmail,

  /// The name replies go to, overriding the SMTP configuration's reply_to_name.
  final pulumi.Input<String?>? replyToName,

  /// The email address the email is sent from, overriding the SMTP configuration's sender_email.
  final pulumi.Input<String?>? senderEmail,

  /// The name the email is sent from, overriding the SMTP configuration's sender_name.
  final pulumi.Input<String?>? senderName,

  /// The email's subject.
  final pulumi.Input<String?>? subject,

  /// The email the template is for: verification, magicSession, recovery, invitation, mfaChallenge, sessionAlert or otpSession. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locale': ?locale,
      'message': ?message,
      'projectId': ?projectId,
      'replyToEmail': ?replyToEmail,
      'replyToName': ?replyToName,
      'senderEmail': ?senderEmail,
      'senderName': ?senderName,
      'subject': ?subject,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      replyToEmail: pulumi.decodeOptionalInput(
        map['replyToEmail'],
        pulumi.decodeString,
      ),
      replyToName: pulumi.decodeOptionalInput(
        map['replyToName'],
        pulumi.decodeString,
      ),
      senderEmail: pulumi.decodeOptionalInput(
        map['senderEmail'],
        pulumi.decodeString,
      ),
      senderName: pulumi.decodeOptionalInput(
        map['senderName'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
