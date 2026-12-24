// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_destination_media_package_setting.dart';
import 'channel_destination_multiplex_settings.dart';
import 'channel_destination_setting.dart';

class const ChannelDestination({
  /// User-specified ID used in an output group or an output.
  required final pulumi.Input<String> id,

  /// Destination settings for a MediaPackage output; one destination for both encoders. See `mediaPackageSettings` Block for details.
  final pulumi.Input<List<ChannelDestinationMediaPackageSetting>?>?
  mediaPackageSettings,

  /// Destination settings for a Multiplex output; one destination for both encoders. See `multiplexSettings` Block for details.
  final pulumi.Input<ChannelDestinationMultiplexSettings?>? multiplexSettings,

  /// Destination settings for a standard output; one destination for each redundant encoder. See `settings` Block for details.
  final pulumi.Input<List<ChannelDestinationSetting>?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'mediaPackageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelDestinationMediaPackageSetting>,
            List<Map<String, dynamic>>
          >(
            mediaPackageSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelDestinationMediaPackageSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multiplexSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelDestinationMultiplexSettings,
            Map<String, dynamic>
          >(multiplexSettings, (value) => value.toMap()),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelDestinationSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelDestinationSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      mediaPackageSettings: pulumi.decodeOptionalInput(
        map['mediaPackageSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelDestinationMediaPackageSetting.fromMap,
        ),
      ),
      multiplexSettings: pulumi.decodeOptionalObjectInput(
        map['multiplexSettings'],
        ChannelDestinationMultiplexSettings.fromMap,
      ),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) =>
            pulumi.decodeObjectList(value, ChannelDestinationSetting.fromMap),
      ),
    );
  }
}
