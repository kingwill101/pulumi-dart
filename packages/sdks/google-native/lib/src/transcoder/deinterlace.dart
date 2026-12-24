// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bwdif_config.dart';
import 'yadif_config.dart';

/// Deinterlace configuration for input video.
class const Deinterlace({
  /// Specifies the Bob Weaver Deinterlacing Filter Configuration.
  final pulumi.Input<BwdifConfig?>? bwdif,

  /// Specifies the Yet Another Deinterlacing Filter Configuration.
  final pulumi.Input<YadifConfig?>? yadif,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bwdif':
          ?pulumi.Input.mapOptionalInputValue<
            BwdifConfig,
            Map<String, dynamic>
          >(bwdif, (value) => value.toMap()),
      'yadif':
          ?pulumi.Input.mapOptionalInputValue<
            YadifConfig,
            Map<String, dynamic>
          >(yadif, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bwdif: pulumi.decodeOptionalObjectInput(
        map['bwdif'],
        BwdifConfig.fromMap,
      ),
      yadif: pulumi.decodeOptionalObjectInput(
        map['yadif'],
        YadifConfig.fromMap,
      ),
    );
  }
}
