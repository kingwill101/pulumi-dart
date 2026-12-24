// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_zfs_volume_nfs_exports_client_configuration.dart';

class const OpenZfsVolumeNfsExports({
  /// A list of configuration objects that contain the client and options for mounting the OpenZFS file system. Maximum of 25 items. See `clientConfigurations` Block below for details.
  required final pulumi.Input<List<OpenZfsVolumeNfsExportsClientConfiguration>>
  clientConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientConfigurations':
          pulumi.Input.mapInputValue<
            List<OpenZfsVolumeNfsExportsClientConfiguration>,
            List<Map<String, dynamic>>
          >(
            clientConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  OpenZfsVolumeNfsExportsClientConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientConfigurations: pulumi.decodeInput(
        map['clientConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenZfsVolumeNfsExportsClientConfiguration.fromMap,
        ),
      ),
    );
  }
}
