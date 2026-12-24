// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_profile_link_channel_response.dart';

/// Contact Profile Link.
class const ContactProfileLinkResponse({
  /// Contact Profile Link Channel.
  required final pulumi.Input<List<ContactProfileLinkChannelResponse>> channels,

  /// Direction (Uplink or Downlink).
  required final pulumi.Input<String> direction,

  /// Effective Isotropic Radiated Power (EIRP) in dBW. It is the required EIRP by the customer. Not used yet.
  final pulumi.Input<double?>? eirpdBW,

  /// Gain to noise temperature in db/K. It is the required G/T by the customer. Not used yet.
  final pulumi.Input<double?>? gainOverTemperature,

  /// Link name.
  required final pulumi.Input<String> name,

  /// Polarization. e.g. (RHCP, LHCP).
  required final pulumi.Input<String> polarization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channels':
          pulumi.Input.mapInputValue<
            List<ContactProfileLinkChannelResponse>,
            List<Map<String, dynamic>>
          >(
            channels,
            (value) =>
                pulumi.Input.encodeList<
                  ContactProfileLinkChannelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'direction': direction,
      'eirpdBW': ?eirpdBW,
      'gainOverTemperature': ?gainOverTemperature,
      'name': name,
      'polarization': polarization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channels: pulumi.decodeInput(
        map['channels'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactProfileLinkChannelResponse.fromMap,
        ),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      eirpdBW: pulumi.decodeOptionalInput(map['eirpdBW'], pulumi.decodeNumber),
      gainOverTemperature: pulumi.decodeOptionalInput(
        map['gainOverTemperature'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      polarization: pulumi.decodeInput(
        map['polarization'],
        pulumi.decodeString,
      ),
    );
  }
}
