// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_user_info.dart';

/// Meta information is used to improve the performance of the service.
class const GoogleCloudContentwarehouseV1RequestMetadata({
  /// Provides user unique identification and groups information.
  final pulumi.Input<GoogleCloudContentwarehouseV1UserInfo?>? userInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1UserInfo,
            Map<String, dynamic>
          >(userInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        GoogleCloudContentwarehouseV1UserInfo.fromMap,
      ),
    );
  }
}
