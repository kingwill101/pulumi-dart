// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_plugin_location_s3.dart';

class const CustomPluginLocation({
  /// Information of the plugin file stored in Amazon S3. See `s3` Block for details..
  required final pulumi.Input<CustomPluginLocationS3> s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3':
          pulumi.Input.mapInputValue<
            CustomPluginLocationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3: pulumi.decodeObjectInput(map['s3'], CustomPluginLocationS3.fromMap),
    );
  }
}
