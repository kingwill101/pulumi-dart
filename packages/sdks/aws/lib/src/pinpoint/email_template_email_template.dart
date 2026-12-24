// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_template_email_template_header.dart';

class const EmailTemplateEmailTemplate({
  /// JSON object that specifies the default values to use for message variables in the message template. This object is a set of key-value pairs. Each key defines a message variable in the template. The corresponding value defines the default value for that variable. When you create a message that's based on the template, you can override these defaults with message-specific and address-specific variables and values.
  final pulumi.Input<String?>? defaultSubstitutions,

  /// Custom description of the message template.
  final pulumi.Input<String?>? description,

  /// List of [MessageHeaders](https://docs.aws.amazon.com/pinpoint/latest/apireference/templates-template-name-email.html#templates-template-name-email-model-messageheader) for the email. You can have up to 15 Headers. See below.
  final pulumi.Input<List<EmailTemplateEmailTemplateHeader>?>? headers,

  /// Message body, in HTML format, to use in email messages that are based on the message template. We recommend using HTML format for email clients that render HTML content. You can include links, formatted text, and more in an HTML message.
  final pulumi.Input<String?>? htmlPart,

  /// Unique identifier for the recommender model to use for the message template. AWS End User Messaging uses this value to determine how to retrieve and process data from a recommender model when it sends messages that use the template, if the template contains message variables for recommendation data.
  final pulumi.Input<String?>? recommenderId,

  /// Subject line, or title, to use in email messages that are based on the message template.
  final pulumi.Input<String?>? subject,

  /// Message body, in plain text format, to use in email messages that are based on the message template. We recommend using plain text format for email clients that don't render HTML content and clients that are connected to high-latency networks, such as mobile devices.
  final pulumi.Input<String?>? textPart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSubstitutions': ?defaultSubstitutions,
      'description': ?description,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailTemplateEmailTemplateHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  EmailTemplateEmailTemplateHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'htmlPart': ?htmlPart,
      'recommenderId': ?recommenderId,
      'subject': ?subject,
      'textPart': ?textPart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSubstitutions: pulumi.decodeOptionalInput(
        map['defaultSubstitutions'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailTemplateEmailTemplateHeader.fromMap,
        ),
      ),
      htmlPart: pulumi.decodeOptionalInput(
        map['htmlPart'],
        pulumi.decodeString,
      ),
      recommenderId: pulumi.decodeOptionalInput(
        map['recommenderId'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      textPart: pulumi.decodeOptionalInput(
        map['textPart'],
        pulumi.decodeString,
      ),
    );
  }
}
