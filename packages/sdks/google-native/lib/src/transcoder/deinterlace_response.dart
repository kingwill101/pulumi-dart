// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bwdif_config_response.dart';
import 'yadif_config_response.dart';

/// Deinterlace configuration for input video.
class const DeinterlaceResponse({
  /// Specifies the Bob Weaver Deinterlacing Filter Configuration.
  required final pulumi.Input<BwdifConfigResponse> bwdif,

  /// Specifies the Yet Another Deinterlacing Filter Configuration.
  required final pulumi.Input<YadifConfigResponse> yadif,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bwdif':
          pulumi.Input.mapInputValue<BwdifConfigResponse, Map<String, dynamic>>(
            bwdif,
            (value) => value.toMap(),
          ),
      'yadif':
          pulumi.Input.mapInputValue<YadifConfigResponse, Map<String, dynamic>>(
            yadif,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bwdif: pulumi.decodeObjectInput(
        map['bwdif'],
        BwdifConfigResponse.fromMap,
      ),
      yadif: pulumi.decodeObjectInput(
        map['yadif'],
        YadifConfigResponse.fromMap,
      ),
    );
  }
}
