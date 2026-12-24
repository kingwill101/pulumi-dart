// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppDefaultChannelProfileWhatsappConfig({
  /// The description of the app version.
  final pulumi.Input<String?>? description,

  /// The display name of the app version.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// The phone number in E.164 format.
  final pulumi.Input<String?>? phoneNumber,

  /// (Output)
  /// The Meta phone number ID.
  final pulumi.Input<String?>? phoneNumberId,

  /// (Output)
  /// The fetched Meta business profile thumbnail URL.
  final pulumi.Input<String?>? thumbnailUrl,

  /// (Output)
  /// The WhatsApp Business Account ID.
  final pulumi.Input<String?>? wabaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'phoneNumber': ?phoneNumber,
      'phoneNumberId': ?phoneNumberId,
      'thumbnailUrl': ?thumbnailUrl,
      'wabaId': ?wabaId,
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
      phoneNumberId: pulumi.decodeOptionalInput(
        map['phoneNumberId'],
        pulumi.decodeString,
      ),
      thumbnailUrl: pulumi.decodeOptionalInput(
        map['thumbnailUrl'],
        pulumi.decodeString,
      ),
      wabaId: pulumi.decodeOptionalInput(map['wabaId'], pulumi.decodeString),
    );
  }
}
