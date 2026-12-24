// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference.dart';

/// An Android App Bundle file format, containing a BundleConfig.pb file, a base module directory, zero or more dynamic feature module directories. See https://developer.android.com/guide/app-bundle/build for guidance on building App Bundles.
class const AppBundle({
  /// .aab file representing the app bundle under test.
  final pulumi.Input<FileReference?>? bundleLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleLocation':
          ?pulumi.Input.mapOptionalInputValue<
            FileReference,
            Map<String, dynamic>
          >(bundleLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleLocation: pulumi.decodeOptionalObjectInput(
        map['bundleLocation'],
        FileReference.fromMap,
      ),
    );
  }
}
