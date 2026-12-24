// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentChannelProfileWhatsappConfig({
  /// (Output)
  /// Output only. The description of the Meta business page or profile.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Output only. The fetched Meta business page name.
  final pulumi.Input<String?>? displayName,

  /// Optional. The phone number in E.164 format.
  final pulumi.Input<String?>? phoneNumber,

  /// Required. The Meta phone number ID.
  required final pulumi.Input<String> phoneNumberId,

  /// (Output)
  /// Output only. The fetched Meta business profile thumbnail URL.
  final pulumi.Input<String?>? thumbnailUrl,

  /// Required. The WhatsApp Business Account ID.
  required final pulumi.Input<String> wabaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'phoneNumber': ?phoneNumber,
      'phoneNumberId': phoneNumberId,
      'thumbnailUrl': ?thumbnailUrl,
      'wabaId': wabaId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
      phoneNumberId: pulumi.decodeInput(
        map['phoneNumberId'],
        pulumi.decodeString,
      ),
      thumbnailUrl: pulumi.decodeOptionalInput(
        map['thumbnailUrl'],
        pulumi.decodeString,
      ),
      wabaId: pulumi.decodeInput(map['wabaId'], pulumi.decodeString),
    );
  }
}
