// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_profile_link_channel.dart';

class const ContactProfileLink({
  /// A list of contact profile link channels. A `channels` block as defined below.
  required final pulumi.Input<List<ContactProfileLinkChannel>> channels,

  /// Direction of the link. Possible values are `Uplink` and `Downlink`.
  required final pulumi.Input<String> direction,

  /// Name of the link.
  required final pulumi.Input<String> name,

  /// Polarization of the link. Possible values are `LHCP`, `RHCP`, `linearVertical` and `linearHorizontal`.
  required final pulumi.Input<String> polarization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channels':
          pulumi.Input.mapInputValue<
            List<ContactProfileLinkChannel>,
            List<Map<String, dynamic>>
          >(
            channels,
            (value) =>
                pulumi.Input.encodeList<
                  ContactProfileLinkChannel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'direction': direction,
      'name': name,
      'polarization': polarization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channels: pulumi.decodeInput(
        map['channels'],
        (value) =>
            pulumi.decodeObjectList(value, ContactProfileLinkChannel.fromMap),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      polarization: pulumi.decodeInput(
        map['polarization'],
        pulumi.decodeString,
      ),
    );
  }
}
