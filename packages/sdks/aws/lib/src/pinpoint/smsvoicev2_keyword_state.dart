// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Smsvoicev2Keyword resources.
class const Smsvoicev2KeywordState({
  /// Keyword to configure. Must be upper-case; AWS stores keywords in upper-case. 1-30 characters and cannot start or end with a space. Changing this forces a new resource.
  final pulumi.Input<String?>? keyword,

  /// Action to perform when the keyword is received. Valid values: `AUTOMATIC_RESPONSE`, `OPT_OUT`, `OPT_IN`. Defaults to `AUTOMATIC_RESPONSE`. Must not be set for mandatory keywords, whose action is managed by AWS.
  final pulumi.Input<String?>? keywordAction,

  /// Message to send when the keyword is received.
  final pulumi.Input<String?>? keywordMessage,

  /// ARN of the origination identity (phone number or pool) to attach the keyword to. Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? originationIdentityArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyword': ?keyword,
      'keywordAction': ?keywordAction,
      'keywordMessage': ?keywordMessage,
      'originationIdentityArn': ?originationIdentityArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyword: pulumi.decodeOptionalInput(map['keyword'], pulumi.decodeString),
      keywordAction: pulumi.decodeOptionalInput(
        map['keywordAction'],
        pulumi.decodeString,
      ),
      keywordMessage: pulumi.decodeOptionalInput(
        map['keywordMessage'],
        pulumi.decodeString,
      ),
      originationIdentityArn: pulumi.decodeOptionalInput(
        map['originationIdentityArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
